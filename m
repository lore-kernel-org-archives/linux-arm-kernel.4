Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8515C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rdag8JHo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTjOWc62
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IGuxwUV3LrdFIp1Gky2orsR/lA/qckmulrlHAQpjQ0Q=; b=Rdag8JHoJcwya0
	/SmeFKgkx3rONuqMvsN3+aWCW1a6Eb5cpgE3yO7SI3yTMNbdLkyvyjMCNZ0zTqVwORYmPjGohEJgt
	d2aPL9Uozpav5ntn16Rmn/53f113u6dagIrM9UmQ8H87A/u+xjoTImQHIs20MAJPjDgW3hh7rbn6J
	BrQM6ajCYLADCb/bmEpFQNCpBNxleukYdxaAVcDuP3gajIEZ9hOfOfsZdHylGma2bE/9PwD26da5g
	N1iYwUm9762isslIMPWOx0ao0q0F6p69sPIAfbVnIYZ8newd0acZNCA5R4c2lb6V69tf2OuqoY8UH
	++7eU6bOh1eQb4cFYEiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5nF-00000005Z2k-3cvt;
	Mon, 30 Nov 2026 18:08:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5nE-00000005Z2b-3C8T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE3CC62255;
	Mon, 30 Nov 2026 18:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197C11F000C1;
	Mon, 30 Nov 2026 18:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062079;
	bh=IGuxwUV3LrdFIp1Gky2orsR/lA/qckmulrlHAQpjQ0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTjOWc62SHoLgAQ+SgJ3tfOzdqTRezdntUDop2SMyzSZcs1+vn/Q0KDiXu60bLWGy
	 VqJCXVqOedRVcJWJWc1Ff6EOkWUF+Nvvd8fJr5zLfEJ5DI2ilhkgC3HNbT87p1L5pt
	 lUj1hndIGMY8PMhWmYAQMKGk/zay8JgLN8EnE4wqLy6UU+GaT4djyrlGnlZtmgQUij
	 o30PQ1k4zymA0RvHZDDEfoKtbW0Za0ACYQ0+EOb0UOahAw8+Pbspo6Z1aQ7AEH93Og
	 OXzKGJhdu5C2r889UOwD0dyI5MI10rrP67shENTUTwswF2cw/EEw/bpvJxZxnk1Oaw
	 5JdHXrfS7EBZQ==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	d-gole@ti.com,
	jonathan.cameron@oss.qualcomm.com,
	elif.topuz@arm.com,
	lukasz.luba@arm.com,
	philip.radford@arm.com,
	david@kernel.org,
	souvik.chakravarty@arm.com,
	leitao@kernel.org,
	kas@kernel.org,
	puranjay@kernel.org,
	usama.arif@linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH v17 00/34] Introduce SCMI Telemetry support
Date: Mon, 30 Nov 2026 18:07:50 +0000
Message-ID: <179606201979.2084651.18264980354005343097.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124194841.1147072-1-cristian.marussi@arm.com>
References: <20261124194841.1147072-1-cristian.marussi@arm.com>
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

On Tue, 24 Nov 2026 19:48:06 +0000, Cristian Marussi wrote:
> [TLDR Summary]
>  [V17 highlights]
>  - addressed more Sashiko reports
>  - added a few more SCMI Core fixes that ease per-protocol logic:
>    + added more consistency in the SCMI Core Iterators machinery
>    + added centralized check (SCMI Core) for truncated reply
>      + Reworked some SCM Clock behaviour to allow for truncated checks
>    + SCMI protocol core initialization refactor and fixes
> 
> [...]

Applied to first 9 patches sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[01/34] firmware: arm_scmi: Harden iterators state parsing
        https://git.kernel.org/sudeep.holla/c/2f230c3714f1
[02/34] firmware: arm_scmi: Additional iterators consistency checks
        https://git.kernel.org/sudeep.holla/c/b7c4069735cb
[03/34] firmware: arm_scmi: Make Clock attributes size deterministic
        https://git.kernel.org/sudeep.holla/c/d35843464f51
[04/34] firmware: arm_scmi: Add centralized detection of truncated replies
        https://git.kernel.org/sudeep.holla/c/5b07c36129e7
[05/34] firmware: arm_scmi: Introduce a dedicated SCMI Errors header
        https://git.kernel.org/sudeep.holla/c/20d136413e0c
[06/34] firmware: arm_scmi: Add new SCMIv4.0 error codes definitions
        https://git.kernel.org/sudeep.holla/c/2dfeafbda2d7
[07/34] firmware: arm_scmi: Allow registration of unknown-size events/reports
        https://git.kernel.org/sudeep.holla/c/0a8624160377
[08/34] firmware: arm_scmi: Refactor __scmi_event_handler_get_ops helper
        https://git.kernel.org/sudeep.holla/c/cb96c7c1ed1a
[09/34] dt-bindings: firmware: arm,scmi: Add support for telemetry protocol
        https://git.kernel.org/sudeep.holla/c/00591d75250a
-- 
Regards,
Sudeep


