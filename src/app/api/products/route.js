import { fetchProducts } from "../../../../lib/data-layer"
import { NextResponse } from "next/server";

export const dynamic = "force-dynamic";

export async function GET(request) {
    try {
        const searchParams = request.nextUrl.searchParams;
        const limit = parseInt(searchParams.get("limit") || 6);
        const featured = searchParams.get("featured") === "true";

        const products = await fetchProducts({ limit, featuredOnly: featured });
        return NextResponse.json(products, {
            headers: {
                "Cache-Control": "no-store"
            }
        });
    } catch (error) {
        console.error("Erro ao buscar produtos:", error);
        return NextResponse.json({ error: "Erro ao buscar produtos" }, { status: 500 }); 
    }

}