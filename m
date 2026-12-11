Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327CB606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 10:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYxh+99w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gp9S3maQ;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ApaNgZo8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=; b=eYxh+99w6jPfWX
	1I9YkA/ql01BbNC/xtD86wuba/P9zLl4S3L1ZrKWJzASRdR4D0gzVK65B/3pRt89VQT7/W2VvsHyN
	qVInt38aEJ9ZXhgYeRlwSnPQFwcj8E6lr1iBThpqXyKa8EHYs+n6UpbPc+qx7nvBbXYVG8xGmMMGf
	KLhk02LMFMO7k0KD+68iqGCNhPV7JD4VM2GHmfk9nnOIRGnOoOhRbsGZIwk08bYVH6BzsIBU0GJr7
	cJ/ZH2KWRoKeoZX/KeHGSzRIcOKv2NGuH/+SdNnewFIB6iR2/MX5UkBJPmI2Ik6guq+qD3BNeY4mt
	PInZ1SspDO7z3SdpNDEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxgJ-00000000OQy-0OxF;
	Fri, 11 Dec 2026 10:16:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxgH-00000000OQU-0qEg
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:16:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=; b=gp9S3maQX640u3Wx/S95DRRr2O
	HenjkE3IIzJr1hjS5xZy7SYssGGwKg6ckzX2dQrxBIjq/5/mOYfVVhteXdUeMcnPLTyz98N5wfVPX
	iYgJlRt/20k9VduMTl5oU0O4i1I3f1z5RMSPcqd3uPK5B74fMyFyYvWSm7fldlgw1HORlNnkK0PP2
	l15AmowOx3yOwdN4HzCcteG/nDC4sjfRVFirdxNX7ebhxzKCiqIVo6hjR4DUvEb4RLZCVISzZhj05
	fGK2RytnY+NFzLwXl6S08eXcZswd8xjZ5bcrOR0hdPFUIcbHq16IGFHhhbyzSRU4T81osUUZIkac9
	azgiixYw==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxg7-00000002Wsc-1AKp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 10:16:46 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3500885e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 02:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796984196; x=1797588996; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=ApaNgZo83JcGWiaCMJDCzJJmpkl+9bfi2B1Reo0JzgIyHckEihmMWPotbkBncQGFLo
         j0bq9rbYyFms1qjFRSYKkBUnx+oooHUA4dx/24uqhO9Ki4NhlC7Og9TouQLX7d1+RYAH
         inHEv6aopwq738VC0ki919uED6KzTN8ayOpPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984196; x=1797588996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0GZyp/7QpHktcNKok3mv7JwfRxbsPeF89gRLgDYMD4=;
        b=2sOqyc7jEfEqFJ1ltdTd6CxKh1kcOIwWH9usXT8m+UGPbAZpIs73g4qCc16dTYgt9e
         /sYke/QQf+aGXsqd4jL7eIE6/46VQtKiUydRo9a+QzSBuI1pqdZN7hgq3dyIi65citMY
         LUXr+FsC+yxT1yQtSTomxnk0Tda7WA5PdNo8cvtnSgkCjx2isMdwtZfOuGgUZnIBXsQH
         yUwP/yBYihD+eR2QKR7pwGv4IDIWyVfBcj5rgOghH3y8RfusKplOil0zZlChZD19w2z+
         7JISH7P7lsszgBpdx/nK2s3/b4iP4hbNIYqgxHI5Ukz0C+kbpaXnEi+Ea+D4fy/yHZSJ
         QDdA==
X-Forwarded-Encrypted: i=1; AL+hErF7DBT4YGeB60qwtAvyBpcXhOMatokQvGUQH2Hv0/bTU8bh8IA18b37r5l+Akxw5zRxzwyG/uRHYMT72iaFek8O@lists.infradead.org
X-Gm-Message-State: APuU4Z+UJO5luILBzUeMigZnwv9afxTnIPAnE/FK89wHp6HXECLnHEFJ
	kOopYG9fnRbonGr3AoiUDMJwMdtVJvoAe+1tOF1smHUJGU9cqhtsgtBHRRD+9V2Wxas=
X-Gm-Gg: AZFdTZfala+HDnhTNYm9FhXwFvaFq0QWFueuB4ZAFQObe41wOP6rT0+iMvcmwmy/fxK
	GHyFXlwTkIeQWWdXvcLqTF0n8bQ/WZlOOEasZWOIEmJ6+hwrUnOlTEaKggnlEE2/q/NGcDFWYVR
	lGb/NocJmFhQNnEz+kn0xU3E7w01h9WALA6fzpVfEDf/QK65qAdlNBPe02xrcesgLfbbSIRmj2d
	ydZDK3eYrc8Kzeeui/wJKxmh161ipZKtnmpcz2tRym8U8NnOkFQ+7Sa7l4WKB5LCTPRJgoHp1Na
	jJvlKkocP4Sd772ORYiCVp0M3NDk/q71uLoSKF49kBak1X914rDLr7eAa0oEUSvymk8M5Wf8VKt
	4vmVKsiJDqrLI+x8BFKMeESTrAOeQ+SGl3jbhSp6mA9i3SY1aiEAar7cRO5lU93Mlq7APbqGwFb
	98VfaJyl5YzoVoc78YCApZeyNtmN5LQaww850ceBqWiEqtlB3kWF7dvcjkm+opcZDrHl8P9ZuEq
	RXQmvRxyvjM6BzV5VUTIgdLAxeDym10GBr3qB87SJVrntZeiHLSNA2LS2X2v5wOsbOPE5whfg+6
	ftGrE483S0ubsom6Ag5FBr8MHpiQziIPnuIF/bhrzhdIKgwWkgy/y+lOeVY/EI1yTsGgKTNSZ10
	OEnwmnlyC30bVIJkUic9i6393pb2KO4SEX5FXjCCS7DWW3x4/6UEE11hRMhP4fR+XqxEj20sK
X-Received: by 2002:a05:600c:e54d:20b0:4bb:71c1:3ca6 with SMTP id 5b1f17b1804b1-4bc27a253b8mr23335215e9.21.1796984196239;
        Fri, 11 Dec 2026 02:16:36 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.amarulasolutions.com ([2.196.40.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79d7fdsm28907785e9.10.2026.12.11.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:16:35 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>
Cc: simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity
Date: Fri, 11 Dec 2026 11:16:15 +0100
Message-ID: <20261211101618.1473593-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
References: <20261211101618.1473593-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_101639_650903_C25AD56F 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset line of the panel is active low. Fix it.

Fixes: 33f1be2df81a ("arm64: dts: imx8mn-bsh-smm-s2/pro: add display setup")
Reported-by: Maxime Ripard <mripard@kernel.org>
Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
index 98dec3c42060..5e4c3f00412f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi
@@ -96,7 +96,7 @@ panel@0 {
 		backlight = <&backlight>;
 		dvdd-supply = <&reg_3v3_dvdd>;
 		avdd-supply = <&reg_v3v3_avdd>;
-		reset-gpios = <&gpio4 29 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpio4 29 GPIO_ACTIVE_LOW>;
 
 		port {
 			panel_in: endpoint {
-- 
2.43.0


