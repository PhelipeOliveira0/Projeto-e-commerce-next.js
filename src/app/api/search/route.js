import { fetchProductsBySearch } from "../../../../lib/data-layer";
import {NextResponse} from "next/server";

export async function GET(request) {
    try {
        const { searchParams } = request.nextUrl;
        const query = searchParams.get("q")?.trim();
        const products = await fetchProductsBySearch(query, { limit: 20 });
        return NextResponse.json(products, {
            headers: {
                "Cache-Control": "no-store",
            },
        });
    } catch (error) {
        console.error("Erro ao buscar produtos:", error);
        return NextResponse.json({ error: "Erro ao buscar produtos" }, { status: 500 });
    }
}