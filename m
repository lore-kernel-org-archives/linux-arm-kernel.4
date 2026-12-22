Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DF5606A692
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 08:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nnHpiQ/H;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=NMJuz1aG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=L/5g1cW3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bXLu77BCl4bYK85FUH6bPDxPbnG11QT09PGa0mda1Zc=; b=nnHpiQ/HPUimrA
	TjGYCwIsQRDxWIMYpf6NYz1dT5Bb44VKy6tdedjDjzHZhDF/fy9jGBekbwpyudd1hXiRwYfEu6JEq
	S7mFqz0U5/QsK14K/LbNCrcqKjVSNsVDhmYte+N2tffEx3DGb4/lh6Zuoq4sDTUrjMLmhZ09SZF5t
	u9sawicHYL48OB7iImA4DbsX9UtKmGLXeCOt2632/OtmTZgTRE3+bIFYJqAO/ihN9worJEOTVO6/Y
	8mw0JPBD1Ae6y1rS2dFplUemxdRTbdDacIaGrNTlVwKy3Q0jNCE3B1TKtjGomnYJqH4JdQyKGjOtw
	Jrg0rumnfbuBbbfXfK/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1F-0000000A26T-3Ox4;
	Tue, 22 Dec 2026 08:14:49 +0000
Received: from fout-b3-smtp.messagingengine.com ([202.12.124.146])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfv1D-0000000A25F-2DPK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 08:14:49 +0000
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfout.stl.internal (Postfix) with ESMTP id E251C1D00146
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 03:14:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Tue, 22 Dec 2026 03:14:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797927284; x=
	1798013684; bh=bXLu77BCl4bYK85FUH6bPDxPbnG11QT09PGa0mda1Zc=; b=N
	MJuz1aGER7YvaeYrEHa03wuRth4TUWwaYbXn8ZRr45f49UdY80UOnWJ/OlqRklDc
	qA0aMChMufvoZ2GUWtmZxJQUSXLWegDe5lgxtOBYvsbnml1vYrqWjlipqXsjey04
	rs3arlXxqOFPCo21Te+3erazpGvjsG8UimMmyFtX+WZt7kMcWImSd0Zqb+R95UrH
	Y9e8+DN0bRunozxZo+mVLfnD/tVWAJvwkA07wVLJv48VZFqv5sdMNxXDejmQNWe3
	iJKMSYPzj6O/L1O2FpZ3/HAYMbbOkUI4kZrqqYTAtCjk0UacZW1AfA4bJjEKqnO6
	oaskLx9uSbpleJ/eCu8sA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797927284; x=1798013684; bh=b
	XLu77BCl4bYK85FUH6bPDxPbnG11QT09PGa0mda1Zc=; b=L/5g1cW33db9d/cCu
	cnywxkjF6Qb2ppPmnSRVN79Be8B73tAvqLESMCq53JM8mKMXkETv7TyNzcAAn7Vv
	kbMXU77EEoc89zn70fc6sRjGdOSNlTbngU9VSOsUJ3+oDtc8+9ulNnqVmFnTbylQ
	px34u8EZXKTcNBF0i7ikCeaN0r3wATT+ixTQ4OgCDlKvmfVeMasAHhNla4R/jUyL
	ut/szB+2QoiuoLPvtt9hSyq19jmB5W54vsiTMQhFQ8FK3ZSnU86VWSVc8zjKVs2W
	s+HWSKIsf9A2dgS2mAmCzq8oiACWZmHgrhlJkPKeY04sQcClFc04EMWpupjdRUm2
	dNYlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797927284; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:Rt3lDFCBqJ7JCV6hPn6bLFureL1QR9Bld6+VIw46smjb0vI
	R6FDTsahRLN8IDQvzdFBIaN3kYntb+AYPIpUkhSb88DDk18O7XrjdqBHuLSb0cil
	o9KfYkbeRlVsRuWrSNAwwQbFpV41SN2gqRH4m2ZIhKQEUGgQwenIj+YKc6yYsjYl
	C6o9dUZsuLAllIE3vcWKPpzOD/Vw4qhbWNrWshWN0D+iK/lUVbAWoloqwzOSjXG1
	2JzbZxIqKh9T0L+gfRlrO9LwMesNikUPBDpRI06Y0YjlIb2ZAu2UqhkYIRocWj+5
	WgAiCUvJ95K3Vkpr48vNtMTC299yodxJI8PA0OQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jVwNXhUOUXqN7rTs4JdPI+D1UvegbsIJ0f8+oVDkNUc=:bXLu77BCl4bYK85FUH6bPDxPbnG11QT09PGa0mda1Zc=;
X-ME-Sender: <xms:dDEqayzmde3JAul8G71_uBiPJKCBtGMX5WehTt5MzGiyuYE27549yg>
    <xme:dDEqa6NH06lUl-A1xrpR3PnFrAH-rdsBs4N9OcMHPgo4da-8RnlYUKSbP0TquJiNW
    zrBfcEPikfX6fHtANRVqHByvwk6dXng0A33RBB47iEWQZByvMiIN54D>
X-ME-Received: <xmr:dDEqa6eOd0jVDqHh99IxsIfjJmu4tP5NIaEUEHs7aMgDbLO9hxx-dwrEB6T4hnw2R8jrqMX2Q0fjaYPsQJ6uNrVl9LLn-vn2HMyZP9VEGg>
X-ME-Proxy-Cause: dmFkZTGwaOaG4lHHJA/R+s8y6MG04C41uJEq2r/BJ6xMAn8qaBwULHgNBsZ4bEuy1qgrsl
    wwnUUeNnLDwWKGiTax+GTaHQzcAYW4DQOKdICLehOCLof5X6g7D43iWKGdDYqfombVf3ae
    3DnCPjGRzIDD7q4vhPHiyil5Iirll3yXP1iTW6HuGwTvVdRdnLyyxxtd7F3C8G/BGmN7zc
    /AkwWjb7cktyGCk5ISh50UlINlp9anI7rdzBAhqAlpVUKphsGTtmNvcqifjbYOmiTWgBln
    dGN9AkRrzo1llGFDs4hTTjCfSeZeS2tfRlIWFJjGn6qTH2M+jlFw09rUGIcc5zd1Dy/0IY
    cB9+Oi2GT9c+oAdC8qjnFEq9q8rGg59XnEvOFrSQa2zPStcxrte7ai6MFDcdwiiXzOIXPZ
    1YlYMqVgWW0hcsz74OH+YUgcKB8q6/tbdIyMPKdYPF86eDagBv9IBNDynGuQSGJLNcWNvL
    74HurXoLaWNV2/qVL+d2sxe1CMv1bIss0uLT5TWkYIKNxXY4xFjmwVTkvG+/x5AI+wI7jz
    xEx8smkueMYrLRJihbAGzBUlDeP01aW1z2ckrGkPO/zw+9088uYhBtSTxmeRO9DvJGjVVY
    p1MZgPYsxpItQreMUiJvuwVAKAgm5qTFEY8AttS9pGKH1KfRrlHL4Po+YLYw
X-ME-Proxy: <xmx:dDEqa-6fq7uL9tLKvNJYW48m6R0k7XuauDBmVhzFq6thdlwVbfhheA>
    <xmx:dDEqayKf6vnh6b02gHQpmzRSmodstsXiwbEEvDVgnS-7V0G1jiz5sA>
    <xmx:dDEqay7pXgChot4iD_gurub_42lrIK6qFzLqi_C2FmbwoG9ysuVJ2g>
    <xmx:dDEqaxa875KfQ6upe5AOy1H-A-qrK_UhCZdl8pmKZ1eCORD0RB4ZtA>
    <xmx:dDEqa7T2eK0NvS9owyeOAmwxN7vQIcdqo6UmGnDTgLKt1iu5n1JpZlTu>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 03:14:39 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Dragan Simic <dsimic@manjaro.org>,
	Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v11 02/05] arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Date: Tue, 22 Dec 2026 21:14:18 +1300
Message-ID: <20261222.reply-v11-dt02-rk3566@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e1a31f6b-4c24-3202-7256-36e02cbc17ed@manjaro.org>
References: <20261221115714.99826-1-midgy971@gmail.com> <20261221115714.99826-3-midgy971@gmail.com> <e1a31f6b-4c24-3202-7256-36e02cbc17ed@manjaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_001447_730746_91C98253 
X-CRM114-Status: UNSURE (   7.94  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dragan, Midgy,

On Monday, December 21, 2026, Dragan Simic wrote:
> The RK3566 also has an NPU

Yes, and it works with this driver. On a TaishanPi 1M (RK3566) with
Armbian's 7.3.9 kernel, which carries an earlier version of this series,
int8 MobileNetV1 gives the same top-5 as the CPU. The compatible,
registers, interrupt, clocks, resets and power domain are the same as in
this patch. The IOMMU there uses rockchip,rk3568-iommu; I have not tried
rockchip,rk3568-npu-iommu on it.

Midgy, could the nodes go back to rk356x-base.dtsi, as in v8? They are
disabled by default. The commit message also needs fixing: the RK3566 has
an NPU, and rk3562.dtsi does not include rk356x-base.dtsi.

Jiaxing

