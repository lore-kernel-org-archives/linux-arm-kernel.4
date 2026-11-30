Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1446606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OoYvuX4B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybjatITJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=; b=OoYvuX4BnkHtRC
	L3sgKecXj4In8hF2UmW4B2t9yYsy/fdFv1sU7NRcHG33D7V4Ta3zoVpARAAhJKTRgUWA/AJAVNOSK
	molosYuDapDY52oUHF3WcAR/XbfzvRKyS5IA70eLy4TBi673b38N9Xb+/d1p49DRie87hFp2Yhcdk
	bVHCU38wcxDR2WtVVxil3EYzbf5ZL1/KAuMFUKfyxkQWRI02SnaWPPSn2rvxcxO3XG+Z7v32VeFJ5
	nd2FRuM410TtdQkn9SGGsk9wuSI/f0Kl9jm8lRly7e/vrNKoG1wu8rMQ2b65P+XQhiTDDDpRKruSD
	pk70rP9Ssw9sgfsliwZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXujO-00000003PBM-0AF5;
	Mon, 30 Nov 2026 06:19:18 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXujB-00000003P8P-1MDk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:19:16 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-380c28f9e35so11017442eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019544; x=1796624344; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=ybjatITJrPc0SfbwPxqVmsm1YO0FdTtoT0t/hqcPh4XIZ+q9HFetNANIjCmHMIzUIs
         7D6hjph6jLOZkkEmUpCp96z/bZHR9SPXGeU1uPXF9XlVEeApg/qdCpH2MElh5722h8/w
         LuuK2/Wg2S0jiinhrmMtj1er1KiZqScvYXREzBv2L94NZkBNZJuDedSNfL9AJccuuIdN
         yD8Kjyowy78tWUze8Oc3WSpJh0cKaMCQyOKCLkcctJI6Z/ewM3ScG2QlipvOVNB1A1fG
         6Qp9wDE0dU8OVkO736KnRcFePSTxArnlxRs0mzgaryXVjLtIwPerwCAnvreluUoziwCE
         nbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019544; x=1796624344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Dazl0wFHVjx14HdnremuT7takwraLBdP4Dk0rbBKLE=;
        b=lpwWbk8LfnDti29MuDXCAkg1STjCzXJtLv58TZjeJQsE6pdkYxi0tCwHaOT6magxAQ
         kiuhJJsa5HfvB6QZSy9oCqZZacM7zetqi/MxLJAbMPlE5ueubx+AHTIGCcXG1dlg15To
         krX/ZdtbE1yJGDw6/yD4lGf2Ri06vMESf3n4/C+gdmp6B8LPX3vxRpvnk7d9/LsusPDj
         uFzDNDmy6Gj0RDW3kxh2LKkBXfDDhNN7ofab0VogweltXmz1iaV+PruZ144at1fk2Gfa
         UJKUp760wC9JSY5H55XCFlLoUT4fgmir5HP2OC9w+1Q2Gbxk3qMzbJ0w4Cw3HfYoERX3
         3T4Q==
X-Forwarded-Encrypted: i=1; AL+hErG12KhywHtc/WczWZLP1tXFrBNwJqaovHex7IVox+JHRc3PT6ZzSGAnCw7bVt56KA9U7jv3K7bokAH4uWlsgv3Q@lists.infradead.org
X-Gm-Message-State: APuU4Z+MmudAhayffSAjJUpcBZdtsMgCFn1AoNwOZZBflI+LyF2zlSyP
	SV4VS3ceBB3n9q4zMwfGb8IfqgoaYykpnTml/z1pUfqpyfSP6t8bI3jV
X-Gm-Gg: AZFdTZem6AClU2SpzlDPje24pvRn7isxszUxcIyFTnwH8yDiAk71ebH8nScg8M2eM/1
	y3bb1ZfQ0GOnLcPJ54m11C8qOqyajnoiIyjZmr0LbumGxhpHdTW73tOyVibI6o3eVAkJEOOI1Rj
	rpr1xGZs8c7PFBMka7oXkb00XZjinSYlfzyE6kxuEuBdfWTZC7Tc//E2aKlQuZZ3YYpQyRlwF7A
	3vU0B1Wn3TnvnM2ldh9dIuUvLmG9SoB+M2GbCl8Cv5Fy9KOTFU12AdFxWNXmbxSl1LG/tjKSBmg
	IYr01DiEBzikA++jD95ehkZQfRU8MBNeNSt2jTQRqbIipT5Y9O8o72UuW3htpygL6ySeJlTFf+s
	evr8+GiWdfZOlS4yAzQM3zMcVThNYqJ4XXn0ZsQrE9WgQ/4UNXQ2q5Z7Ne84PBDXk6lmb+LUoDH
	9vnoWwWgyeRVGl4eiZkz3Q5d1ONfB2a+o+T8cdDnTFxBjATsKfOr04SoF5SzBiKGWiiXsaqkvyP
	SnRZidWvf4mZKUMGQfxrHMiUPGqQoxRRFAfqSUxdc2LyV2BVS9oUgwoah1BQqwu74WUCYvH9d2d
	n+vAwMkHJzOXNVYoDFvPUwoD6E0djr9FuhsFTPODwPb5
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr29659547c88.4.1796019544186;
        Sun, 29 Nov 2026 22:19:04 -0800 (PST)
Received: from localhost.localdomain ([183.82.31.95])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm122120784c88.9.2026.11.29.22.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:19:03 -0800 (PST)
From: dineshkumarv85@gmail.com
To: Frank.Li@nxp.com,
	robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de
Cc: daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Dinesh kumar v <dineshkumarv85@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: Add ADLINK
Date: Mon, 30 Nov 2026 11:48:18 +0530
Message-Id: <20261130061820.66437-2-dineshkumarv85@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221905_368174_791DD2F5 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dinesh kumar v <dineshkumarv85@gmail.com>

Add the ADLINK Technology vendor prefix for device tree compatible strings.

Signed-off-by: Dinesh kumar v <dineshkumarv85@gmail.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index e467da45cd7a..162a4a9d8c18 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -68,6 +68,8 @@ patternProperties:
     description: Analog Devices, Inc.
   "^adieng,.*":
     description: ADI Engineering, Inc.
+  "^adlink,.*":
+    description: ADLINK Technology Inc.
   "^admatec,.*":
     description: admatec GmbH
   "^advantech,.*":
-- 
2.25.1


