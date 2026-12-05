Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBF9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8J+iRoU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlqMZz/C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=; b=e8J+iRoUoYnLXa
	PzBQHiVA216JkT7+2ziykXc+z9Hi6b35ozWdJRCzAQo3NrKO5eMvxMrpQ+4U/aXXQggskF8q7wh7k
	7Mdi2YadggjdwCfPSSYgGf7ZD6xalxW8Lca7Z6HpvJ5hVTHPTfMZB8Q7sLy7HL5eg+wYiZsANQZja
	1jjO2qggU0L+tg9DfqzopexGSQ9nvQVKOLpLur3rcPFSx/dQZsYcG4a2+oBaRriWOq3gzS9zmjhZm
	2TacbMCZ3AXuLVaStGz+PV7b2XQqpXWecviqWclO9C5TDNPU4jByrFLLXxm1Ckwiq5ZWsWqQGzNBi
	LQQt5rTqLrssJU3VqVIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTS-00000002hC7-0g0S;
	Sat, 05 Dec 2026 17:23:02 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTK-00000002h49-36eH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:59 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso1022308a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491374; x=1797096174; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=MlqMZz/Cgxj8dgfLTaZW6212ZlLq3J7J1uYSW3Haocufark1I8/n9ofo1VXzBw7Mko
         ADAkjZ/gO9b2TiNk8EMbsb3eelH4KOwtgFPfH//5c5ON49DUNmaCgY65WRm+f+mUoBO4
         UTHW4iSG1y0mNrxqVcBL/l5n2wYkV0oBopjpd9EObDJkeMOhnPoDUpL1AYt2tCYhuzo2
         yIn7Jed8Qco6pr5sMzxKyk8Z+6OQJWwbrWFcwR0IUj4r8ZbdnEiQW5JKTuwM9/fv9OQ2
         el7hxSZ8CV2UXB2UQjgqNV3e5YhvTD8dEkOwjgCnvKk2/C4RnDxiyrHyQ5mIsTtULBO8
         AgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491374; x=1797096174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sMeMzEf7xkuSpWsnUVAXUmg9Tsbi9qlCNNlK1EdMteM=;
        b=FNO5CPTkANNPagIIEyoWfOAcPwwy/3++2fjVYSSj+P7qb8kWQ3ZPw82NmAFuRajmYz
         vjekrKOdFX002+Q2nL4k5ejEiV6faux5h7HNy4yiPRt+T1wUxtOobC+rnv8kThh4t6hU
         4Ey8zJSWk0rrUhV6E0VGcW/mfyk1jRWypDtrdWwMHv2LYcPYaj/WwwPen1oRX5Rp092e
         ZdGaJQ03yDi1hD4mC5tzhF7Nl1dHyHR6Xk/CAfcNoimrlLDT2jOyVR8H1gh5QDtfoTry
         1JdOPtiFAtsafVfOdLNux3ye6N6o3syXqveTHtbord7f9i+8PhVYGHqzG8zQZYOMM5Ow
         mp6w==
X-Forwarded-Encrypted: i=1; AL+hErHjHxyWYM/vW3CvL9LdhKWnv3dfJ2wWV4x4U+bPZDTzW3DkUy9oy2ULaiFKQ54jDZnsucqkB1zpzSEkR0stMmG+@lists.infradead.org
X-Gm-Message-State: AB4q+uGbygjNQd7np3ZdoBUtfiMZFp0w27pdwYbxRxG7/9oK5KBhSnIh
	1RYFE2NoDBCQG2FT7dnZqpbF2XeE1iGzU+lM2Bt6vJMQhROlpFH4Z7Cw
X-Gm-Gg: AZFdTZfQ1tSVSTfXkWp53Ic83W2TxQY4V3+2W0GPex8XWD/lmZIqdMqauM2d9sMlt7l
	y7uSpmVwY3Fhhww3pwpk3CFIMkiJ3KSayYoF+bdZ4R5UrCzSj7rVg4GeJQm9BAKUcyc5XdG0M7w
	uAAcYe0HDv/XeXDjw4yBj75GjvKjc1bLt0TOBxaI5BUeDrpTNCYaqF0BpqXfuG8C9Sw1BU+lvUf
	KZvovVJKbEWEmfQLvDzJLgi0Dvq6r2FM97eCQdj6mAqOnuHmlol3UhBVzeGfJGVF6O8SBgKzWqn
	u0I0WueRHF83R12SJSOUrvAa2b7OzCfrowUQx8iF/FBIzvO4b0Z0jxM1gijqNUR3zfkm/DJ1Hap
	AVVRmokS38DddbF7TBpjiuWhp9G1arpkYRj2wBKDTizzstADpQb7OzSItvTZeJhcpVZwpuwma/c
	snN2ZUa9Z1qENKhcmUKSeWSUaxolCiwMd5uBIrG7SpERROBqfq2CLCry9wHhxCmM/2J7JMywnqB
	QvsmbRRuaAvLD2A1zcOqGPsoq4dfJLRTwOGCT9uUJQGmAU9ERI/wZEZ3PO3IXNG/JHcIUqvRQW7
	DRvKGSc12P4aeyz1pNobR1oPF28/+RE8gNB5ues1tzZz+0W7f8OtNCJL7VvZVZNO15KPP+bPsK3
	vvyePmPdggeUFPAyFYwpTlq1P9KwKeYsIJJmRDFJ40s44
X-Received: by 2002:a17:90b:1d45:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b5e054c21emr5171119a91.4.1796491373749;
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:53 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 07/13] net: ethernet: mtk_eth_soc: use BIT_ULL() for the required clocks
Date: Sun,  6 Dec 2026 01:21:46 +0800
Message-ID: <20261205172152.3142989-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092254_839363_D48AD59D 
X-CRM114-Status: GOOD (  12.69  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare for RT3883, which requires the fe clock.

required_clks is a u64, but mtk_probe() tests it with BIT().
With fe (11) required, along with top_netsys_warp_sel (43),
the probe fails.

Use BIT_ULL().

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 4099d7c426..83a829bfa0 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5266,7 +5266,7 @@ static int mtk_probe(struct platform_device *pdev)
 				err = -EPROBE_DEFER;
 				goto err_wed_exit;
 			}
-			if (eth->soc->required_clks & BIT(i)) {
+			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-- 
2.53.0


