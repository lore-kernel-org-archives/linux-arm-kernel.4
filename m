Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536CA606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qGeOyBU6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I81oL325
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=; b=qGeOyBU6Yn+abd
	JIEacb+H4KMAa3qQrd21SG/phDWn2lKpkNjnTXGGKujkibeQycY3buXoXi9YXdy9dMuk2J3dGN0UT
	XSlfdMX1ka808xzXyE+ANWYfvCcETatKT4dY6bhFxIUd23CjsrKrPf5D777mbPe68hywVFPixEQQ/
	AO+3waLB07VyGLsG7YiCB3fAw4EERSX+1EbyHlL+TBx1S/D/9pzo0f2GWcHG67JEljyC4fpCVKwhb
	Fs26i+Rpa+vP1wf+8fTolEZr6M5QP+g3EpuLrDW4BgRbccR25QwlYJQROp2odbF50syVFnUxqXfU9
	EaOU0xaoej+hQ+L07dWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXu-00000009kIh-3Geb;
	Tue, 08 Dec 2026 17:00:06 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXk-00000009k6h-2NOe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:59 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38190551625so6601728eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749196; x=1797353996; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=I81oL325VfoecDzUUS1/61FPWmYnt5K4Lc+M2vGOXpiFdh6m5JlGRJXRg6Eo0lnzHL
         E3ipi2mplh1wqKFI5o5YT+b7nhBPxkeRlfxp5hFbR5127VQD/Nnkn0opbUBLSYUb3PG1
         UHgOZBDIZ+H4rRbcSiGQq0JzT06ezckHsBfyop1qLua7BEImdVau23wYG2Xm1PUF086a
         A2PnBvqJqEmL5dnYEuzTcZ5fPH+YpRqRROIOAg1BbawjdJJ9Kn2ynzp37KCr5GM1tjOP
         c6Bq3dRkrV+HxVc2EGRWN9dQ3pDAZx09Ries46QVeW4RvidG449LICCUqP2z/VCGXJey
         OMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749196; x=1797353996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxHcU+mi/xCwYqdlguC15bHr1L+n4isOdyn3LJ5c460=;
        b=wCjAfXQnV95RHIAMl1espck52GwICKzrir+71f8c9w5j0M5idXDvEgdF1ZFJe3yOeQ
         Dtei3qSklloNKp9y058WpR5N6g6yAH7+n2cjzF5MAgFeqmsQ7PuWPTvhencKGiK0JgPd
         r00tF2vYNJnTGjPV9b5g6LQYfRRmpw5McpKvUqQl6jLuv+FxVIFljJlE7jsNnlOBRrko
         7soUuQoUNPBpos4R9ruXFGdX/LxgCwN8aXaYQyh9Sc+FEcVDkl4LJcpC1vUi2McSWwD/
         c/Fdw8EpkThSoSpT54ZcrHyx25Y7h4DtMPKyih6BWS824fHvByPwqsFpeVpgUW0lQXJd
         5XiA==
X-Forwarded-Encrypted: i=1; AL+hErF6kJdKq7i2xN62cNB4dihlwThUZsqBJug9O6u8xPyHo6w7uA3Uf8pb4RVepnSLzie6I7LnWu3KaD6GcyxK4B4Z@lists.infradead.org
X-Gm-Message-State: AB4q+uHzoX5Pf4CW8aiJr6I6euTn5U84dlJjFrIfq9AKZ4Crf2mvCLkR
	zZ2hDiLklY/eEDDnQ9vYwqjLZSzUZbACx+nWL3EqMDgXFVuiMv3wOjSPiNz/+Hgg
X-Gm-Gg: AZFdTZfJjbzJelP8KFotW9EN1zxxgtIelDngXOs+PQeNKUKjmJkOrZ4/7Oy3saF87wu
	w9TrBsAFHy641mlqUeLAB7Fiq+hWocj9kbEDIjH91HStcDJLNJhUU6RQKfREHpmjsyeCx5eBCyD
	3OSymxo0tZtjei47GC4dKMPBBz45Fyz/jah6DIl5478ry/xH86vE3clt9lsqy1tZ/Yty2QQQMFJ
	LUINvoL46fR2avKS6Q38TvM0vrPPNAp1/MaMESq8bcItvX36bIKHf1PooUQUQnR591g2Q20URhc
	Q6zQRPFBB/E/ixlKJtk0CEJdNpPvUahWPgmMteZbBgLrXmk0KiyqbLrKB17T30JOtJIdFlyFysv
	vIN8+o34D3hLhxPULTvVI0MRtuwNJcEyOaIG+tIYP5P9b2LetkjuvXURbtWqvVyZgAgKgTbD9Ln
	HVrRAlBQXILQjNkuLM+LbykI3ARbS3zJ4cJeEgmHP+Mf8aBriJM/j0c/xF2Y/EbpyMdM0atrcqN
	eVulcDxDaGsLNIPiJydCxC+Pnn1zm3zSblD0mArTe+wOuEuHY99PxE1nzAXy0XG1irQJHr5p9GK
	FqM9zE+wutwXzpW68K7FJ62Q+KYz0wPtXTB9nAGXE9XclwMxiNAd2BOFmGmoMmN31hJ4Cv+CEHc
	=
X-Received: by 2002:a05:7300:e9d9:10b0:386:b54a:7f6e with SMTP id 5a478bee46e88-389bc5627dcmr83096eec.6.1796749195872;
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:55 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 3/4] dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:47 +0000
Message-ID: <20261208165948.1280063-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085956_605825_C7E97D47 
X-CRM114-Status: GOOD (  10.64  )
X-Spam-Score: -2.1 (--)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Glass <sjg@chromium.org>

Add the compatible for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2 and a 128MB SPI NAND.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Place the entry with the other Luckfox boards, in alphabetical order

 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..2f7217051 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,6 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
+      - description: Luckfox Pico Mini B
+        items:
+          - const: luckfox,pico-mini-b
+          - const: rockchip,rv1103
+
       - description: Lunzn FastRhino R66S / R68S
         items:
           - enum:
-- 
2.56.1


