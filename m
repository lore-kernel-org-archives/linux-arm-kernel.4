Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63104606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpGU+T1Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUG9a77r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2+8MFf+xsryD3eazQd1vm16GakXhJWe4LhMmC8qDdXk=; b=vpGU+T1Q4WVl+z
	TEI2PEQqVTOW6aGvdyGE5E77Yq4/L2zIfvHvo0dkAEi0c6nI6COiJM9dK1i2PXmri3yafFkr1Uoee
	nKStRN1FG376XJgRwmekQjSk/5GOIN6b1CFTju9bZsWuMhD1BKA03LAkqMTSpHZG2HhIcJr4MufnV
	0EO0/MH8Y4uwaZ4paLG0je8nyGuVdNLdrfsMgkSQlz4UGLTddG8hqvDqAaf4UwU+8UK/S0s1X9RzU
	Sr4PrbYtG7Zm49NA4YZprFHFe6C2+RmNIzlVPud87HXDQyJtt/fA3wG5bBwlxdfZAzC4eheZOfoTy
	osDoTqsdyX5UdNGrfHXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5gJ-00000005XzQ-24Yn;
	Mon, 30 Nov 2026 18:00:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5gH-00000005Xyx-3ZC7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:00:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F7C160A58;
	Mon, 30 Nov 2026 18:00:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE321F000C1;
	Mon, 30 Nov 2026 18:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061649;
	bh=2+8MFf+xsryD3eazQd1vm16GakXhJWe4LhMmC8qDdXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUG9a77rha8d6cUpuEK2cl6jaHfwSaQlkrVDGCL8m1EfWLYrHIU6UlxaXIHV7z6fE
	 vLMGBHSJzUOBAnsf3fBUIuIIn0MDcTy2NrzRmr82XWwME5Msm/0Sft67H5NE95ps3u
	 7RLRAdqUbV+z+aEqIgm1XS2sjcdNRZY5lIsdnO+k2j3E2ON1yfi/xIl4qu72Pu/au+
	 fjXpQjfLmWa90cL/u8RvRXXJf3n0dqMamgiY6vL+VweVq/kG/Rsei/VFlp6GCDz5kw
	 CJu9lKmYgzMCsOM3qaC1DLQxoFklRkUu8NYf82aampHiTz5myyqkrkYUu4kKFT9E8i
	 9CKPqPmZUe5bg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	philip.radford@arm.com
Subject: Re: [PATCH 0/2] SCMI protocols fixes and refactor
Date: Mon, 30 Nov 2026 18:00:43 +0000
Message-ID: <179606160947.2082501.5574993799523050415.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124185111.1022322-1-cristian.marussi@arm.com>
References: <20261124185111.1022322-1-cristian.marussi@arm.com>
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

On Tue, 24 Nov 2026 18:51:09 +0000, Cristian Marussi wrote:
> A tiny series addressing a minor protocol initialization issue reported by
> Sashiko (patch 1/2) and a general tiny following refactor around that same
> protocol initialization/fnalization code.
> 
> Note that the refactoring moves around the scmi_protocol_put() calls on the
> failure path of initialization AND on the protocol release code flow: this
> basicall causes the module_put() where needed to be called after the
> protocol devres group release, which is how it should have happened really
> all the time to avoid races at unload time. IOW the logic is a bit changed
> BUT there should NOT be any functional change...at least intended :P
> 
> [...]

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/2] firmware: arm_scmi: Invoke proper protocol cleanup on failure
      https://git.kernel.org/sudeep.holla/c/8e6f6ac801a0
[2/2] firmware: arm_scmi: Refactor protocol allocation
      https://git.kernel.org/sudeep.holla/c/8f73e0d4c53f
-- 
Regards,
Sudeep


