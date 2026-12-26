Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBE1606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kDWfJJPe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtEmkhsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=; b=kDWfJJPeyWINZLVojOJ8AlEFT5
	VAmBAz0Vrgbpjl8T61/4kgJ34LLaZcIfRYT20dm/VRDKxbYC+eSb1cENYySl7oh5ZxDnkZ++c3oNZ
	6pXu4T9AsBm8woyNfLCVmhh2jiDpcs8383EWxMjJjLiBih7DBenlUEr6WhzkCesfIsp1Tu+UXqBDp
	0CmuuXLrA1SpyDzQ2Bmq7FOXqmgVTzLbz/Cwoumpim5RAoslWonC5KBXUnQDJr2TTGv4vs8afNVEB
	8gX8M7AQcn2LetXWR56W6kJhyt+RX98/qQMqJsWdkm6WacOUV3a6f2wZSZSMu2lEqBMR+DeoKXUX/
	vJ4c4O8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQGP-0000000HO6P-1V18;
	Sat, 26 Dec 2026 11:48:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQGF-0000000HO1f-17PR
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 11:48:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 082104101B;
	Sat, 26 Dec 2026 11:48:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285710;
	b=EEtU38vuQcbT00Q3+JKfzvhxYeWvpUvIfr7oqx/922GZ/3IAZCfi/wEhdvAd+o3q8Sor
	 dknRomb3nQyV8pcakKjG40ZmDqcjVVUrTenTuSrbz+tYFmdfU/FD+rSmAxDt0JeMo54V8
	 e04xYoVe4+cV2ohfacuwcuCJjCnTqx9JhKOe2nghPWWpGh4EexmUeYPle7E+1m6asCYOy
	 icSnlZiBR3quF6sxJyF8ZfITxnePLZdXYctayrHlwHxE9ECSYB4WbLvle5RFRNy16MMY5
	 Piz/f65O9vHDWue2G/Zk4v6h0HVEAhJRW7K7glGhzfUyOSb+l23prr3lsdrfSnCnhbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285710;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
	b=M7OMup0rdDcNJdk+RfnkAMVVqSPCkwiyxUbaHq8veL2W2QDdckKVhOpFCB9YvNyZ84to
	 3wEijiXdy2nIUlaQQhkFzTEePJQ3BORM5ru593LScRd4VoLJk2b+b82vQeZTBg6kxLJsw
	 rnHUzUiJZCopsKTpREAQn2PMG/QS8vQOPIoCEW7oPpIw/s/Mm2qzZSCiO987u+kC6zFd1
	 oNmNKkVVNZdfCIUL3sbNXEy8kTZ8w1LtBRkvUzBBvswi9MVEeMdjYGjhqlRYP1NICUcCh
	 fLQTI0IoHOdGrxI6CZ9cq5Urwist+azK+uCmB7vB6e+ZdYhbYooCP5an+lc3CUwnctQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 75E061F000DA;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285710;
	bh=7lyQk5WHYT5rHvq8pQUrYHnYjRTLcZ9aogF8z5Ne+dw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WtEmkhsF5He2utAyVBIyCYBjPF50Z7u3bcQ3m9zromGIhawpKAiKoc9hSoAHFql+u
	 YsCakCz1M3DSrpFI+Y2bXz55DTWrZ5UYDN+qrIXEghhSRc3nkaqBtSEa83RLPf10Hn
	 WUM7trTG7gkM5rm9o8znbwxohxgCCgKIMqWeHC04lLN1Y7OqnUNlQCT8VtgBC91Bwv
	 AK6evcLA7za6CiPUgT7F5SGT5UGBE7+gMhVnaDW6PCwt9iXsESYycRuWhR/cwLKWWn
	 sgUtJ6PpYdGjZ7ajfdx63x3cn6+fycdrt4Klm1uAqZiw+tYvFZlZCvKTBgO267dcDR
	 apgQuWTRXgL7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 019EA57BE6;
	Sat, 26 Dec 2026 11:48:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/exynos: dpi: Fix panel_node leak and panel ref
 lifetime
Date: Sat, 26 Dec 2026 11:48:28 +0000
Message-Id: <20261226-drm-exynos-dpi-lifecycle-v1-0-caa6323f5202@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0Lut01oKS1hK4aPPm71Gh7agoEQ9
 m4VPyeZM2eHhJEwQVvsEPFNiaYxA78U4O5mvCEjnxlEKRQXQjEfB4brNk6J+SexngK6zfXIGsE
 rJW3NVR0gz58RA62/9LU7OS32gW7+9v5GxNeSP+dTA2sSMjcNA81tUTphnUatQ2NkPq+98qbSp
 pRNpoDae2lRSOiO4wPt0if/yAAAAA==
X-Change-ID: 20261226-drm-exynos-dpi-lifecycle-821364b5165f
To: sw0312.kim@samsung.com, krzk@kernel.org, inki.dae@samsung.com, 
 airlied@gmail.com, simona@ffwll.ch, alim.akhtar@samsung.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285709; l=963;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=28sCn+u/91Ec5vi1pZdJEMJX0pr2coOmGi7F2yFX9yE=;
 b=iqhS8GXDI6iIwYGAbp+Ye0+DP7TMXTSxmwOVx5nMfETkLC4eXTQvn5sL4Ncemun6IA7AZL3E1
 b+oRP00RQ4xCTSBt5H2mTkXupXf/uCGBst6v0XD/Ds7yDoP1xrv7DS9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two resource-lifetime fixes in drivers/gpu/drm/exynos/exynos_drm_dpi.c:

1. Release ctx->panel_node with of_node_put() on all exit paths of
   exynos_dpi_probe().
2. Tie the ctx->panel reference acquired in exynos_dpi_probe() to the
   device lifetime via devm_add_action_or_reset() instead of releasing
   it during component unbind in exynos_dpi_remove().

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      drm/exynos: dpi: Fix OF node refcount leak for panel_node
      drm/exynos: dpi: Tie panel reference lifetime to device probe

 drivers/gpu/drm/exynos/exynos_drm_dpi.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-drm-exynos-dpi-lifecycle-821364b5165f

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



