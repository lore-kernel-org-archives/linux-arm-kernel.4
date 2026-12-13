Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE0C606A687
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zX5ZF6il;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8/i5X9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4CZ3na15quV/5FHGxATYyd4zKRI95Wh9L+7b7Dze1Ao=; b=zX5ZF6il7E2nVq
	yM57k4S21vSoS4RtLYliSog4VKedQZRSlc2WISN4xaacbJRHoS7cgOMCpU0EJ2f4P3jn5biw3eGzP
	2tIcLCWplAwLbx7OHfDx47iKFAGRbGXYNglqARqTVBic+4J5PL0puzKM6njXAEwjsdj2dqgrFxtZQ
	q2iyScfQa0NTqxPb0tT+TaJ3LZyKOn3xjxW1p/gppbyzLkfqUiTlT6Kvs7/3u/1CiAqvHL1+gAgxc
	UlOiYMI89QpJO5ubSl5WJEiJHQ7xJ3qTwreYI2Xk0deZ8xjedHeSRp62zEqbGIXJIfEVPFEEtpIbn
	D+YPnDATD14YeL7TFfgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYJ-00000004y7v-34uk;
	Sun, 13 Dec 2026 13:23:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYF-00000004y2D-3oPX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62E706123F;
	Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AECF1F00936;
	Sun, 13 Dec 2026 13:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168222;
	bh=4CZ3na15quV/5FHGxATYyd4zKRI95Wh9L+7b7Dze1Ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K8/i5X9EzX0zNX8sRZaLCa08tSTwMAI0C8v3DWJsbLSLC4fyKlzFXj+VqDo9KobPd
	 mtopx9fWgI0y1doDIUSdAHb51Ta12fTe04yTi4NrWz8de/YQMtmjM6oOH45WDBYg1g
	 0LV2Nfa4/EqiVafvbigKD/tOB6SsvLUc9AoPdci82U1xKMsSv2m7gNcT+ufIY9x2fq
	 RJaowICFz00N/T3WR2mt3rNOxPk9hijAdBTDWF3FWZt8BDRD/XCIAtB1qni7miGHjE
	 Ntynu2J1vfoDqVosXm2tTVL5aikuc99dSUJtCIP6NEzO9bTuoQgM2868nMI+pCrT7D
	 4N58ca9b6bt8Q==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 0/4] perf: Arm system PMU and BMU drivers
Date: Sun, 13 Dec 2026 13:22:47 +0000
Message-ID: <179710226710.2965643.3589287003824980635.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1793986672.git.robin.murphy@arm.com>
References: <cover.1793986672.git.robin.murphy@arm.com>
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

On Fri, 06 Nov 2026 18:07:42 +0000, Robin Murphy wrote:
> Previously:
> https://lore.kernel.org/linux-perf-users/222d98feab5ca2836fdef69fee9113f6f860167d.1791209460.git.robin.murphy@arm.com/
> https://lore.kernel.org/linux-perf-users/c936505c43275f434bce924b7657e42bfb25579c.1789652832.git.robin.murphy@arm.com/
> 
> As promised, this a resend of the new drivers which missed the boat last
> cycle. No material changes since the respective v3s, just rebasing, and
> I decided I may as well post them together as a series to pre-resolve
> the Kconfig/Makefile conflicts. I've also revived the BMU DT patches
> from v2, as some interest has been expressed from within Arm, but again
> they can still be considered somewhat optional as it's only the first
> two which the AGI CPU folks are clamouring for right now.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/4] perf/arm_cspmu: Add Arm system PMU
      https://git.kernel.org/arm64/c/e5053dfba06a
[2/4] perf: Add Arm Bus Monitor Unit driver
      https://git.kernel.org/arm64/c/25df4a945117
[3/4] dt-bindings: perf: Add Arm Bus Monitor Unit
      https://git.kernel.org/arm64/c/c1f7337ae888
[4/4] perf/arm-bmu: Add Devicetree support
      https://git.kernel.org/arm64/c/cdfe50a8084e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

