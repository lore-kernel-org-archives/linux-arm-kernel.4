Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5326A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 06:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UcofBVxx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foW/usee
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=; b=UcofBVxxECnqpBna4C+1f6NCEk
	cpytKOxr/Ru0F5kMu+YIdrwWSZYGCJgYYI9+kTSBKwMJfN3o9zZ6h40+TA6rFbEzr9elS9eeVNemY
	QYl8s7CcdHl0J6tkvBkALUB6Z7WM7U/t7jNewug0XDovBqfHg4YXgcLkDoqqcKyGmwJBytJwsFVzy
	CUsO/6uaPLKOM+hSBOy3lG1Rj4dFO99ZaSKsQ5RNAUpZxpFiqa89ivowQ9urWuHUvm65ozyo4lJcX
	IeGaaGZ/9N43jVhbFFFIkj34BwAvwCEeCM++wKwlVBX31qiQO6uDMVQIRRQAs99khK+yeMupoaQuJ
	R6A4dmgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9fv-00000006xK4-0osh;
	Thu, 31 Dec 2026 06:30:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9fu-00000006xJF-0iM0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 06:30:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 51E4060DFF;
	Thu, 31 Dec 2026 06:30:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6185E1F000DE;
	Thu, 31 Dec 2026 06:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798698609;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=foW/useerhzQVz57RKJVQFJOtrWWjke2zLZisHsfqqLzidj7MD++/ADUVLXoU23ul
	 DacLJRO+0UcChtZkGhwJc+AepvAhGyoofGNQ6y5UCC0MCwLra6FZUP3s/u/oXrtEvd
	 3MQiFFn/DV70IFNpZyHwDtArm6xYDzinKjArb7xx7rm1X5BSeCAGTwKb2BLux9whIc
	 7T8cMwj2VJ34QfLxT8O25B7TMm8BQWnKNut3jeDsg5vp4LzOqco0rv/qpFvGplPmX2
	 woe1lzwxJegHc+neuwElBWNFeqDhX7g5HFOkHmfgxJN1IHR49xQ9qKuR8eBXOVHZ+M
	 /8h9vaAMSeUZg==
From: netdev-bot+sinfo@kernel.org
To: Sicong Huang <congei42@163.com>
Cc: netdev@vger.kernel.org, Steen.Hegelund@microchip.com,
 daniel.machon@microchip.com, UNGLinuxDriver@microchip.com,
 bjarni.jonasson@microchip.com, lars.povlsen@microchip.com,
 linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: sparx5: fix sparx5_owq use-after-free with
 switchdev notifier
Date: Thu, 31 Dec 2026 06:30:07 +0000
Message-ID: <179869860794.3287.10600282788402360067@kernel.org>
In-Reply-To: <20261231062650.2344265-1-congei42@163.com>
References: <20261231062650.2344265-1-congei42@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

