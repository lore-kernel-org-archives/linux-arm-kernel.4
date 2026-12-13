Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A463606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ua9vg5Wv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir4sfY9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OVjbZzM4F6HhYUJpZ1M2LSVReGucU9TrpVNewP2F93g=; b=Ua9vg5Wveu/7uxcgHo8yHvxeRr
	xxg9/wVdxKNJhJ6ecT1npkkDYzfg5BWGhQFhK+zyo5WmqmF7WSoNNBeKEIopBZqnAkZBGgGUYrxhp
	+T8bdNe4czbRi/KzZ4ItZcBY8T1c6O70OpI0Pc+x9ujd2xcQFz+qXeqC1U7UO/R2oVJWtuG+OOc5B
	LYVXDTb+iU5Z+omDGQlKlghxpGO0Es4a5injOxp77j8Dze1KRBVikHN4CiVw4hWsfhqqT+csmrNoe
	P6tskKxpoFg4G2r1nO2zISxynGx1p89r6+PJ6oiH8TCeBIrckAh5TE6XLOaDdaBCfJLWAwLFIJeH3
	vqzYjTwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0M-00000005eMI-1en2;
	Sun, 13 Dec 2026 20:17:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzn-00000005e6p-3QJg
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DCD344DAD;
	Sun, 13 Dec 2026 20:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B671F01566;
	Sun, 13 Dec 2026 20:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192995;
	bh=OVjbZzM4F6HhYUJpZ1M2LSVReGucU9TrpVNewP2F93g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ir4sfY9KpQ4dLs9beurZ+kRfvONuUxaDcNxPvlfT7Xqh6v7tvoV6Jhhgwo/HpNyKt
	 +E2CDSnRU7jcR3du3z9xabuTiyyVbb2dawTEJwe0o1ZzfO275jYAkBYtEMY8I4jfr+
	 MXOiNH/yR+TBAF55xld9of8+0HOZpBys/CwGQ2QTYNkvnrgKMiZ8qPI5zbmD5JwzFK
	 i2LiNmNlv1wqMvYP7RYUwrG3zv9m67CJRKNb/Ho3tZiGdKr6jeOv2PqGiDD9U8jLaV
	 lC22Nvy0/zCXpT9E0UIKzRM+bat0gGxqp6+2rj9WZKaQ9YehtAWYEoNNKLrYGSRMa+
	 KZOjngUOhopNA==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	James Morse <james.morse@arm.com>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>
Subject: Re: [PATCH 0/2] firmware: arm_sdei: Fix NMI backtrace lockups on idle CPUs
Date: Sun, 13 Dec 2026 20:15:37 +0000
Message-ID: <179717256420.1213599.7828754536228041342.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124194707.1030653-1-kas@kernel.org>
References: <20261124194707.1030653-1-kas@kernel.org>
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
Cc: Yin Fengwei <fengwei_yin@linux.alibaba.com>, kernel-team@meta.com, Vladimir Murzin <vladimir.murzin@arm.com>, kernel-team@android.com, Jinjie Ruan <ruanjinjie@huawei.com>, Cong Wang <cwang@multikernel.io>, Liao Chang <liaochang1@huawei.com>, Doug Anderson <dianders@chromium.org>, linux-kernel@vger.kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Pengjie Zhang <zhangpengjie2@huawei.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 19:47:03 +0000, Kiryl Shutsemau (Meta) wrote:
> The SDEI NMI backtrace signals event 0 to every other CPU, including the
> ones in a power-down idle state, where the kernel has SDEI masked. TF-A
> acknowledges the SGI behind event 0 on a masked PE and never ends it,
> and the PE takes no Non-secure interrupt again. Jinjie hit it on a
> 384-CPU HIP12, where one sysrq-l locked up the machine.
> 
> Patch 1 keeps event 0 away from masked PEs. Patch 2 sends the regular
> backtrace IPI to the CPUs that SDEI refused, which wakes them.
> 
> [...]

Applied to arm64 (for-next/sdei), thanks!

[1/2] firmware: arm_sdei: Do not signal event 0 to a masked PE
      https://git.kernel.org/arm64/c/5d5d43296078
[2/2] firmware: arm_sdei_nmi: Send the backtrace IPI to CPUs with SDEI masked
      https://git.kernel.org/arm64/c/f9b4bfee3114

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

