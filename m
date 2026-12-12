Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6346E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PiOfZDyj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxzJJ4/w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yAPBijqQGivaIFd+MIFzZ0V2Ni1e3bIawqMZRhRFCM8=; b=PiOfZDyjYCcpez
	GM3RfiR/0cpQeJAbvUcnoMKQq+4X1UKzIT9pQDYfaM+yz+O4icb6p82oFfrhYP39auuWZ/f8eI3wu
	c7L5X32V3EeJCRN4cxXGGUSFZ6rgDxGiDLlVTuXMlJnnoUVp0bZKgRkOi6gUI287AE+HEMGnVObjX
	0MqyBwk5eHcYR+/dsO4ZCF5BPTh0kZXh2QeNBnvMXXD5XrT1Ng4my0EZGiEZXb7P4rZH/gYpNGrdd
	VTpaDyXOKPbYRS8TYMt+XUJSUJ8ikILJvkQZvv5OgC6o1nVsXqgjTcYq9WKRluqiUf0/FGQaezM5S
	3fnlDbe0Xswqvnpv5H7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJz0-00000002oTB-2P7K;
	Sat, 12 Dec 2026 10:05:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJy1-00000002oM8-3diK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:04:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AC166186F;
	Sat, 12 Dec 2026 10:04:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5BF41F01564;
	Sat, 12 Dec 2026 10:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069877;
	bh=yAPBijqQGivaIFd+MIFzZ0V2Ni1e3bIawqMZRhRFCM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxzJJ4/wcsQFiuUcPvDmwPUih4k2AKN47HjRznWuF1wrxEA5yFCEbBDuoCEwFsZtH
	 VdGOOKjOWQij/VN/MItt3dcJGa5m2B/LGVE/hIAKpfkqOH1sd75Kp0M4+gvA1xRKC4
	 Zc8ATlJwjH4e4ZL7TDRssGiTYXoDKkHaC7fkmMOi7g+hputRt7I51b2LcGxspPeDPT
	 E0+i0mdLKBdJHbXaN31WhFlJVRAUjy9SCo2JqnSikm34i+xUiNykYvswXqcuXy37Lw
	 kHD/y2qRVp4Uwmg+DJAjuDLrww+CWUDcYF5ADfZxdbPd7fXj//nvzE4DTS+pRMZSiC
	 KmWowGH8yq+LQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: tglx@kernel.org,
	bigeasy@linutronix.de,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] soc: fsl: qbman: Disable manual unbind of portal devices
Date: Sat, 12 Dec 2026 11:04:08 +0100
Message-ID: <179706983799.3104288.7322842636544330439.b4-ty@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128-f81b700d6c-u20-0@mail.sdu.edu.cn>
References: <20261128-f81b700d6c-u20-0@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=637; i=chleroy@kernel.org; h=from:subject:message-id; bh=z1NMWVEpCirpwSkzmegyelhECXnL9m3xrh1UPRs/nIM=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWTLyqhbTzgd/0nN/fav2vbk7xNtwl1VNXQs7YyvHHZee qdAaWJSRwkLgxgXg6yYIsvx/9y7ZnR9Sc2fuksfZg4rE8gQBi5OAZjI4aMM38N42fOmrUo9N7c/ PdKi9d7NwpMPwi7EqflP2Pfw/OKbhxkZfpdomAr919jJbMiYf32nVb5aurOMyKXrK3nO3Lv5y1a HCwA=
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 28 Nov 2026 17:47:19 +0800, Guangshuo Li wrote:
> Keep the BMan and QMan portal devices bound while their facilities
> remain registered.
> 
> Guangshuo Li (2):
>   soc: fsl: qbman: Disable manual unbind of BMan portals
>   soc: fsl: qbman: Disable manual unbind of QMan portals
> 
> [...]

Applied, thanks!

[1/2] soc: fsl: qbman: Disable manual unbind of BMan portals
      commit: 48ccbc27753814a4483644c7f84845743b859f05
[2/2] soc: fsl: qbman: Disable manual unbind of QMan portals
      commit: 55127fbe393f19eedd6942737bd4e096ac263669

Best regards,
-- 
Christophe Leroy (CS GROUP) <chleroy@kernel.org>

