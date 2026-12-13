Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCC9606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rod/WO22;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOJYFc2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oEbvTadVb+ZDHU/slT5Oxxqscth7Speed7JQM9/YJ/8=; b=rod/WO22YRKHOf
	CjgqjGxCICdDOIU2qNwjC7HJHvSvj1Ge2N7z6HG0x+IpY2B/q7LVuYOwuPqzY1XwN5MHXtqGliqTz
	WWPSea+cmcw5Upny609gfEHhlRy/6rwV/EYPNIrwKBhuBTcBOD0WVfZQ88Tu5M6ueeUrO4oTim5+u
	Ekaos0sN/rF779ahYaVRztQPl2tYMdht3dWjfGq4bFvmTvym+ledu9R0sqjoXyZj8GswXjsyHMKm8
	4B9S3OlNspay5m4GKXW5cP+bWxb7D5pvU33Y/Ktaf241Mu/64k07lzLzXLhfj5rbouscIICHgz7nk
	GWjz2CxBWzZmXkcYasRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzY-00000005ds0-16Dp;
	Sun, 13 Dec 2026 20:16:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzT-00000005dpn-3ZTS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E008609FE;
	Sun, 13 Dec 2026 20:16:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BA41F01562;
	Sun, 13 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192975;
	bh=oEbvTadVb+ZDHU/slT5Oxxqscth7Speed7JQM9/YJ/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iOJYFc2uMomrIMqG/htsk8+yKIKfdk/P8/9uxgUtKxnAHz419Q4NMj37WjWbxY3EB
	 tpASgeWrGLs0bVEntB91I2G+bd/qxq9Mf7OjFwCr0etSR7xJjOmQJ0VbGddlr/vr9m
	 ycnFYUsT0W68CTuNZUqjBfGbVpAbo79fjexyY2bw8PVRsCSPBEecn0n66mlGe6hMFk
	 mdf7tqNlnP87ZLa3loyOl7iR7mIEWDOmhe80GeWkcNsXbvkQ5vAZxx6lP3rhLoAt3m
	 77UUowwvsAhYjZHMsvZoNSJnEZVPdyjCJrJmhA++JQgOq+GOMZ8jeV8bYxE5w499OA
	 YwIrT65HZ0OqQ==
From: Will Deacon <will@kernel.org>
To: linux-kernel@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
Date: Sun, 13 Dec 2026 20:15:30 +0000
Message-ID: <179717813087.1315691.7510570354150056155.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 27 Oct 2026 10:51:21 -0700, Florian Fainelli wrote:
> This patch series adds support for the BCM5301x PMUs which are AXI trace
> engines present in the chip.
> 
> Changes in v2:
> 
> - addressed Sashiko's review by adding the appropriate title length and
>   group validation
> 
> [...]

Applied bindings and driver to arm64 (for-next/perf), thanks!

[1/3] dt-bindings: perf: Describe the Broadcom BCM5301X AXI PMU
      https://git.kernel.org/arm64/c/246e76ff5257
[2/3] perf: Add Broadcom BCM5301X AXI Trace Module counters
      https://git.kernel.org/arm64/c/0cfc11c6c689

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

