Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2EA606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o2srajY4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mveceU97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JmnPRgwaVaXBLrdVfTFdtYckV+Z92MHI1rhgiLeDxoQ=; b=o2srajY4Fodlbm
	vIszgISujz+jseQHKk/lgsw1h41LH/4+ndf8m2R+p33NClodQRFCoFcWOj7QCKSKLxIv3gxSXU6nJ
	4x79135k8O2zV48A7pzohfYa+4EBdUVKIGlLNI+dvkKVnNGgmIkFUbFDMWkzzGyan+OsfUfEHPcXa
	jyZ4F/vl55kw80Z7fydgSozFXCXre70MinHNPfHQLR+oxZy1rwBarPSoDVmF8efyeZX7OzZYi/uBp
	LcofvVahuhWS9NkImbgy3dJDArdiGVOpEQfQyhiCNh6qK8A6gCmG2ZpVCa79S/8LCESNZnlPy3ocT
	5X4OhvUY8kfACN/G3C5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcAd-00000001ppR-04aj;
	Sun, 29 Nov 2026 10:30:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcAc-00000001ppL-0cAy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 10:30:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49C3960F91;
	Sun, 29 Nov 2026 10:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35DD1F00897;
	Sun, 29 Nov 2026 10:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795948209;
	bh=JmnPRgwaVaXBLrdVfTFdtYckV+Z92MHI1rhgiLeDxoQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mveceU97K9JpDlAqMh9REDXFtuZhcwsnHpNKM2Fb5fzqkrbMWxXpvwKgaJpWxIzOl
	 aofYr7KDLtHviIXxr34rC/ErhKZpAu8zZRNYzj2xRa3+0n/XbVYZMExMILN9ZjlqeK
	 NNJDJcZpIwpW5iKQhchHF/EeaCluk8G6pIJ02sIRAkoB8w9CGJtX+lLfpvCFV0SUdJ
	 d26ntr2iv428Ua7MihBflqnsWZ+0QY/21RcbfWJ1j+BFy/QJhHL74PVZKVRpkSMfnt
	 8AttokoHbhXbExbg0ZVey+HXP/I6MxeyUTnoHFpAPSq9pxq0gglJ3YfwIySTWAlivS
	 BzjhQLVoGCcyA==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261125-gs101-bc12-completion-time-v1-1-8fed7a3a7f43@linaro.org>
References: <20261125-gs101-bc12-completion-time-v1-1-8fed7a3a7f43@linaro.org>
Subject: Re: [PATCH] arm64: dts: exynos: gs101-pixel-common: add BC1.2
 completion time
Message-Id: <179594820278.59682.17132734628635849725.b4-ty@b4>
Date: Sun, 29 Nov 2026 11:30:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 14:22:26 +0000, André Draszik wrote:
> arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time

Applied, thanks!

[1/1] arm64: dts: exynos: gs101-pixel-common: add BC1.2 completion time
      https://git.kernel.org/krzk/linux/c/9fc107eb98607171cc06f6a0cc429c73ed285e33

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>


