Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038AB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h8SPul//;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1UH/qbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rFAQOB6XktK3Wgpko5KcVOVpx7RGmnAAmY6J83jN8qE=; b=h8SPul//c3HI4r
	F4OT5uIMWQndOqOF53DabTq19PjTZVwYg4nNrC0wfnSyQFfpbUJ758w2b4Yo9/kbc9wxtj8LKS3HW
	LW6JUg1jQFvzr2AEJKD4V/zR+qne9TQ1nlmAS9AAI7idzPa29LPcZ6ZAhAx6d1sHog8EAXSjgidc4
	6q6GSGroWZz01CShiNU52j8f0hCixqpD4XTrwayWTBRs0itACFRmYsVlF6kie4t3/SfvOgCpLB0gK
	dRRK8bkD6hvzawCYj5q2Cnzd5xSvmi0A9jPcP/et6qP3v7L7QDWH88cYCmU8GsBBRIv95zFD2fTBG
	q0bIw664bAGAh4mZlg9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5f9-00000005Xlz-0gyJ;
	Mon, 30 Nov 2026 17:59:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5f7-00000005Xll-3QX1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:59:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D1FCE600D4;
	Mon, 30 Nov 2026 17:59:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0541F00897;
	Mon, 30 Nov 2026 17:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061576;
	bh=rFAQOB6XktK3Wgpko5KcVOVpx7RGmnAAmY6J83jN8qE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C1UH/qbYrBubDa6YOHOjKJkYti0pjybRtF13m3t67vu75+rT9hG35NGE29fqGfaEz
	 iO4H/WbIPaP3lwZZ+qbng3VTBaTplK7AM+XRgDHUrf812U0nt8w/Z6rKCbBjs7WsQ9
	 lBr99S6W7ESnRWJzdy4eRL0e82SV4jt7Qvx6NpSGFJEHn/6u1v0ic3f+w+blqTzu69
	 2nYnN7JMudXVUd3Fvodc5Oux/AY+7nZ9GH4F/v4hwPZxDtB7oLXffVqV6YjTmsn8m0
	 9d4MZ4dtVxSdYO06IEZgOdzEchXbaC4vxZEth4smcxkBvKiWs3J2ux2F0qJCJTp99a
	 vTVs9XexpSSHw==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Cristian Marussi <cristian.marussi@arm.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Dhruva Gole <d-gole@ti.com>,
	Dale Whinham <daleyo@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Haipeng Lin <jimmie.lin@gmail.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] firmware: arm_scmi: Don't mark OPPs as turbo without a sustained frequency
Date: Mon, 30 Nov 2026 17:59:27 +0000
Message-ID: <179606152414.2081657.10948730605748518220.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261121-sp11-noturbo-v1-1-37e1083cec5b@gmail.com>
References: <20261121-sp11-noturbo-v1-1-37e1083cec5b@gmail.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 21 Nov 2026 00:56:02 +0000, Dale Whinham wrote:
> If the firmware reports a sustained frequency of 0, every OPP is marked
> as turbo. With boost disabled, cpufreq then has no usable frequencies and
> fails to create a policy for the domain.
> 
> The Surface Pro 11 (X1P64100) CPUCP firmware does this for the two
> clusters that have a core fused off.
> 
> [...]

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/1] firmware: arm_scmi: Don't mark OPPs as turbo without a sustained frequency
      https://git.kernel.org/sudeep.holla/c/3a40be5397e0
-- 
Regards,
Sudeep


