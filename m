Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7F2606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 20:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0F1YnIcv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hVJOGVrj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=; b=0F1YnIcvEp16oEgQ1E39UG1ybS
	W+EFCf8GBKHq0swxe3eLbfhCaSC0gAY0BAiHLPXaJR+4S23r4L58iCEWsKAY1omJjd1n0s5EM/zr8
	YeXY69G/7VtDdpJ6z/gURfxdbSlxXu60VYZ6ABGAy/satkANTr77T9f5W92o+41CvDHUMWdues8UE
	oVFDZheXCe0F50vt2io0th+RgANmIQfoxEoXR1BYNbQBIw2LMSbg9Xl+LAG7S9+s5rRX+j12rh4sy
	Aqi1yLa76n67VKWU6QpObeEInqqXvSHKxbcWOWxFL9Hp+U800LYnAiJWuL4bTL+n+FkO0a0e2wthz
	0w/ATG2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqQ-00000000L3H-0kux;
	Thu, 17 Dec 2026 20:12:54 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHqM-00000000L2L-2fql
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 20:12:52 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so11852645e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 12:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538369; x=1798143169; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=hVJOGVrjKPWKogd07XYjXx+WbQWVfg0VTOqXtiV1CnYmTxRDdVVsCqfn3nl3JbFCNF
         1w2UMAI6qp3aAns73ybPvOMQgYldizqyGSQEG1m+qwdV4blxchSH0c9/G4Rki7Qu6NaC
         GGv9PqHKk4KeroBVJLI0aoysd3k1cjqjXSOzw2DymEn5cd5jQl/yDs3F0NSZ6lFPkWFU
         paUSVH9VfwACv0FgiBWSHEZg/qqVuRhdM2h2FC1tA2W82B73PI9jn3C4Q6P+Zh/TWJWa
         gybZXa422TqX/zL6yZY9JVtNpE5EwGcaAUDubUpbqABWaSdww/nl8qnayD9mnhEHArBD
         BFVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538369; x=1798143169;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=570aCQXkuxCXJdxwz/WdjgDhPZcX6WMc3h1hRMrLV5c=;
        b=VxKtFvLDXaLCYR/3ik51RmyvpnobTo4ysIs4CwrQEjbpMX0yLeOzIZ3ZqF35WlH7kT
         qY7KvQSRe3AIerbGgcV37+rP+5M6XQgp+ipk373OPylSLZDOFsRdMPt58ttD1lct7UvG
         SE9mgB9LF/awkH/To2kSwcUr/+Hq2WKvp+d9JIMp3y/AJcjlQlVycI8zOj7hsZj3D5Hf
         l03r80wQE6zr/Odgg+/ILQYtjWTf0of7TNKKRKQE7M5uw3Er8KItr+czZB/VIqRCzCGX
         q4KMUR8jghxPpXKjn22CTqhk4jb3pH/4ZmNnqXQzu3Zj3VbLfInC4IJpaf8zAH2VFcDX
         E4Yw==
X-Forwarded-Encrypted: i=1; AL+hErFxJIY/W4ylXHtF8He6QriU45my+7Fzt7a9tefXzMUXK+6JunB/bsX6Z72Q9X5C1plofR88wkXks6bJkZfSXwb7@lists.infradead.org
X-Gm-Message-State: AB4q+uFGCMjQZCUUv+YliLTmTtLIoHLCSMPRce2AFzYMcV5aN3IOxx+b
	SRFV3aPgcWDGZj+lHaXSEjRMxL49MynFsoCCT04X8Jrwv6AtA7mQQRj4BmGmaXPxCgA=
X-Gm-Gg: AZFdTZexxp07PrxhfSvjf9h0NI7yLFo0Xh/pJvcKN5M10ffSrmzW2F1Oxd4GP3nKXOj
	sUp/ert05WjFVtTo12usqDewiePDbMxjyhZsoaDxbugweUx227TbJjeoIf3+EIdHGyo6kUCickv
	LdaPv4qaEPRmqHa6tyEcPJuGx4/v+0yVsbyIy2k9HlAMcI9gRnK6N0nSiwW+1rH76qRsyNVhut4
	u/zp6cUlSQr/AeLQvBaSCmJ86dH9ZwLlBc6rGM7Mnc3wnEkaFB77xRLxy7/HbHJEFA9x7RMyASV
	2Tl3QsmKJM8myX910VMCbWchEWn5BGRFV/fEL6G01IZo96dz2323l41Ngu6EwT6XSyox6fNTtJN
	kW3A9DEhByQJfABXs9k7OGgdVmDi7I3TV+ua1u5dWj4Kefa1e1UgXyxszWBeF6Q9X5+E8yMk+1C
	gUdbTsRJP2Dz/z/pOvB7jg2gg2AFiUYXeii5MgCfIEZd7p4Qxj6medwNcDLc7FVdMz4nw13n4V1
	zYUChBjLtomPKc+mcHOwdJ36pAewCy8psnJhK9a5k3xvZYOc2MFtEvD2LkHDYbg9mXNHCQRDKbH
	1qLxhoceOHw+rupso3XovJlTjQpXiynDMVRgYOepOOJuYNZ0bJEU+LAuMofgACV2k8twcQ==
X-Received: by 2002:a05:600c:5247:b0:4bd:8377:c230 with SMTP id 5b1f17b1804b1-4bd9df451c4mr55194135e9.4.1797538368554;
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm250889925e9.11.2026.12.17.12.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:48 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH 0/3] arm64: dts: allwinner: a733: Add DMA and SPI support
Date: Thu, 17 Dec 2026 21:12:41 +0100
Message-Id: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDQAxA4atI1g04GX/Aq0gXUaOmUJWJLYJ4d
 0ddfov3djAJKgZVskOQv5rOU4R7JdCOPA2C2kUDpVQ4ciVy6T12X0ZbFFlykp6bjMlDTJYgvW7
 3rn4/tl/zkXa9HnAcJ1kcN0BwAAAA
X-Change-ID: 20261217-a733-dma-spi-ae52efab4a23
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=959; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=qcgPdhSzqmWf/SbOParjMASa0ujKWNanMbHxb8AC/UY=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvbvOdX/zuzSn9xWFurtxye+Z86Xeds+LUivmV7/3
 Oczp6JFRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACby/C4jw9VDEXufdFXu/3H1
 ivjW0Ctc340MFIrdPx1oCw9fyaPPLsTwV26a/KGgu/sO/3ZXWaacpfOXZ5V9Sa7UR0vpOg3Nb/y
 fmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_121250_719712_FAE8C43C 
X-CRM114-Status: UNSURE (   8.39  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the DMA controller and the SPI controllers to the A733
dtsi, then enables the SPI-NOR flash of the Radxa Cubie A7A.

The DMA controller is part of this series because the SPI controllers
use it. The request lines of the UART and I2C controllers are described
as well.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Jerome Brunet (3):
      arm64: dts: allwinner: sun60i-a733: add dma support
      arm64: dts: allwinner: sun60i-a733: add spi support
      arm64: dts: allwinner: cubie a7a: add SPI-NOR support

 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts   |  15 ++
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi     | 154 +++++++++++++++++++++
 2 files changed, 169 insertions(+)
---
base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git sunxi/for-next
change-id: 20261217-a733-dma-spi-ae52efab4a23

Best regards,
--  
Jerome


