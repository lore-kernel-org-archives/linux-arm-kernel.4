Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A82606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lo0uknuR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajrO6BiB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b5zjLyVIUW54qvrHyLPpXlafF/YEaCWopQ1i7rG0l2w=; b=lo0uknuR1/+8Dh
	iTNuZ2uMUJz0hhSB5euNDwgOPK4Sa1dktLZ1usbdH9FL+pPO/gJ+Ih1lrTuXVYrFIZAESJ/+StHbL
	XEoFZtp5+UW3ffeJ9S+h0kx2QQ9vN2XGrpiIv2pa14laukr9NiJEXa3IEKBJ8fHrs06WZ+3+/T1kF
	Gf4mO7q0xJ/erxEOV/aXGhEEnLQ2Dq9GevDweeQ71tWhUmIpYJPBeSStpGwwyG10IyPOnS0n9mvCB
	qLLbJOeoWtWWoOOWV28n6PHvK3QmlbpDmM7GouC1R+e1yZQFzVacJGeP0gq3k3nqSgzlOtXW8K+7T
	+ewP4L0r7+qERzFERWAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0N-00000005eQB-3Tbm;
	Sun, 13 Dec 2026 20:17:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzx-00000005eBv-22E9
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4170242DC2;
	Sun, 13 Dec 2026 20:16:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F2C1F01568;
	Sun, 13 Dec 2026 20:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193005;
	bh=b5zjLyVIUW54qvrHyLPpXlafF/YEaCWopQ1i7rG0l2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajrO6BiB2dWoH527PHmHCNmzGf7t7ViDEliEj58litWbS82XJnJgCLHkvl6rkhbae
	 mFDrr2RyFQAJzLKTXFIYvfJ/qhsDiasyRoaoqa+89otN9H5j84lca3lYul5LXIdHaz
	 +sps/xlTnyVXcCG3opHmyHNIkz1Cg9NJ3o6r34EF0TCyPHZk1Z9gdrPpaOenlEV3p/
	 5BNP4OO+9WxB+koreMs8FYfBCum8fRzkrK7KLeVIbHIdtgYmriL28LhrhprI7pRcFT
	 3DYqsiFdEqM2ZmvA7Tr2R4Gz7k9fapDIKrLAsQl4WbMIQnvBjhj+4vCWWSOfZLB1wj
	 3yJqC0u7BmBMA==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	agustinv@codeaurora.org,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf: qcom_l3_pmu: Remove CPU hotplug instances on probe failure
Date: Sun, 13 Dec 2026 20:15:41 +0000
Message-ID: <179717290416.1217405.3912579053536192823.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-a35bb25eb5-u21-0@mail.sdu.edu.cn>
References: <20261126-a35bb25eb5-u21-0@mail.sdu.edu.cn>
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

On Thu, 26 Nov 2026 16:29:25 +0800, Guangshuo Li wrote:
> If perf PMU registration fails after CPU hotplug setup, the hotplug
> callbacks retain a pointer to freed device data. A completed probe also
> lacks a corresponding removal path.
> 
> Remove the hotplug instance on failure and detach it before
> unregistering the PMU on removal.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: qcom_l3_pmu: Remove CPU hotplug instances on probe failure
      https://git.kernel.org/arm64/c/23a1ed0a30f8

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

