Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC40E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RUm/yfx3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpMjnbJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0vjwo1pEYxmDNzaemSVYQtfXEGabNHlzLn6jQvn9v4A=; b=RUm/yfx3OVp6+K
	rHpeNCyxKnQo4SQNbrY7ysQ9qgkVl7j8wEgg9XwLRtPMu8z2d0ol1KicutT5BaTxjb5UHCF+WjTCW
	l+GLsTtgn7fFLHsHhflLXsa6Y/eehtEFRKkoDBuXDhmG5ABetI/BjqijJoij8cGv/RIrwNC7j8GRg
	SLEqc0Kc1M6LPG+ZG7tlRsWk0Bawc+LFmtWkKdAJKF2NpOIIvE81URH4jZB9J84z2MFeplS1tQQFd
	eSvSaLSA3be/Gpv+/ofW9Idii7HlZea+DASIKMIHiUrjkVGKn6D1GrKdZrYEtuwDqfmWUBBXfzn0P
	5Mq+qu9hhFU/O74YcLpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXj-00000004xfQ-0BgO;
	Sun, 13 Dec 2026 13:23:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXf-00000004xeg-1PU0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 520FB60A52;
	Sun, 13 Dec 2026 13:23:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495FA1F00936;
	Sun, 13 Dec 2026 13:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168186;
	bh=0vjwo1pEYxmDNzaemSVYQtfXEGabNHlzLn6jQvn9v4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cpMjnbJYlMd926WHJdjatUJdgFTdkW4O3oq0KfaQWHPrNtlyIFbWryyMgbzjy7hUa
	 yybGGE68TIJpLHEwkeP5TBFy3dX+rqUrUfQl/Tb7oBy08t68sRF3f71jWt7agB3BkP
	 2fdF0UU52hQN02FG0cbTgzWSrwOljKCJJPGH2EVRGcXCGhHAfw1KK/YZPdUsUHdDPz
	 KfoKWW8d1BkLPFaP3OkjDBIB/nOkwJfGI3lxss9REx7hGzadZHIL2BK4ZuMBV9iNdH
	 GKngP65ePESnACARii0Blv9d5YlRmA+fp62Y7NBqQpSr9qTDe6Qf2uQHIvypKwq0cY
	 hEYYSIFispFxw==
From: Will Deacon <will@kernel.org>
To: Ben Horgan <ben.horgan@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	tan.shaopeng@jp.fujitsu.com,
	jic23@kernel.org,
	gshan@redhat.com,
	andre.przywara@arm.com,
	srivathsa.rao@oss.qualcomm.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 00/10] MPAM changes for v7.5
Date: Sun, 13 Dec 2026 13:22:33 +0000
Message-ID: <179711461697.3222599.10271228267861381235.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208163130.1840164-1-ben.horgan@arm.com>
References: <20261208163130.1840164-1-ben.horgan@arm.com>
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

On Tue, 08 Dec 2026 16:31:20 +0000, Ben Horgan wrote:
> Apart from the final patch this is a collection of non-urgent fixes.
> 
> Simplify the enabling of MPAM by keeping an atomic count of the
> number of MSC probed rather than repeatedly iterating through all the
> MSCs.
> 
> Fix a couple of off-by-one errors in range checking and some CDP
> errors but keep CDP behind CONFIG_EXPERT. Additionally, fix the error
> handling for CSU monitor allocation and the mon_sel_lock.
> 
> [...]

Applied (without patch 9) to arm64 (for-next/mpam), thanks!

[01/10] arm_mpam: resctrl: return monitor allocation errors as error pointers
        https://git.kernel.org/arm64/c/cc36d7815d7c
[02/10] arm_mpam: avoid hour-long timeout on invalid ACPI table entry
        https://git.kernel.org/arm64/c/f70ef34e7be1
[03/10] arm_mpam: Fix the RIS index range check in mpam_ris_create_locked
        https://git.kernel.org/arm64/c/4f3eecbb246f
[04/10] arm_mpam: Fix MSC MMIO window size off-by-one with resource_size()
        https://git.kernel.org/arm64/c/00e43637905c
[05/10] arm_mpam: resctrl: Leave CDP off when there are too few PARTIDs
        https://git.kernel.org/arm64/c/607e4e41e82a
[06/10] arm_mpam: resctrl: Only enable CDP on a resource that supports it
        https://git.kernel.org/arm64/c/b67d391724a4
[07/10] arm_mpam: resctrl: Limit num_rmids to the CLOSIDs in use
        https://git.kernel.org/arm64/c/711046e92a07
[08/10] arm_mpam: resctrl: Choose the mbm monitor index using the cntr_id from resctrl
        https://git.kernel.org/arm64/c/ec10964da59b

[10/10] arm_mpam: Use an atomic counter to schedule mpam_enable_once()
        https://git.kernel.org/arm64/c/5bccc6f0d41c

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

