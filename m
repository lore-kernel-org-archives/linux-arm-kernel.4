Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45DC60A5BC0
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ywMWwf7p;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=lAcX7nMs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pr7jBE97Ia0ZDEf015RpWg1d1nYTvHzCbOWpsVlGlL8=; b=ywMWwf7pWiouZw
	SvhtE0ZzBY2oIOHxsa9hi/3F8D3eeHF1NkyvSy5prT9WR6GJIyTsDXGTWBVG6Uxzy1/5IrQIhKBMm
	B6Z2LeCbwdQJYMfAOXuJP4lqJogi71SkxydnV9ok/WKgwkaUnS7SpWLZQzKOvzoCz6kEUG3PdYRY6
	Lmva7jRPg908jGl4bXH9TA6/BGDi42211JG9mO2gXvjJ/JuBNpm6WW2ltgIl6tpPQX8eNQYMALhwv
	0OIdD0++qk3HgHSni3oXfMM9Fj0FA9Z015GCUw7k0uGlrj5+hZ3oZiMnIdl3vaJUO2OYx3T34oHNw
	q4FL7x2q9nxXSmc4f4BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69K-00000005cVT-30sV;
	Mon, 30 Nov 2026 18:30:50 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY68y-00000005cIs-2zWH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063426;
	bh=I2ZvzbNQ1AUbxhUolKoCgsj7D+pwPmnaxm6GcdlIncw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lAcX7nMsVe5qwk3zvFErDIV/rfSLz5pJHARmbH/SIxkS62MA+F8CJYOO/2YPeTuJn
	 SVKUBFQGz9yZMZskIitWvmjyYM49drrkiIIE0eWBA84PrDEkff9Fc+XxjUNzY275A3
	 Aeo4NqNqwb9iAOw6Difc31DmOHiWHgV/1CCA2lxmSVM9QqC4s/ANY6GyPH8XIqORR/
	 7SWjccLWNDmWBwfsQhWWgwetyPF+Hb5Tcwbnc+kK3B9La2/OzR1bpSmqyLHyZOQaWN
	 0LCRYGjcFjsLvhEnf1VtrBpHoF7xWmlgUzfNVp1alFhvnISEi0Rv3/5J2rvh3yBbcl
	 HgIcdZ1g5ahug==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EFA4117E0B36;
	Mon, 30 Nov 2026 19:30:24 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: nas.chung@chipsnmedia.com,
	jackson.lee@chipsnmedia.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	heiko@sntech.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Brandon Brnich <b-brnich@ti.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	devarsht@ti.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: Account for sizeimage 0 case
Date: Mon, 30 Nov 2026 13:29:27 -0500
Message-ID: <179606297695.348956.3807904301438209645.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019160003.2375198-1-b-brnich@ti.com>
References: <20261019160003.2375198-1-b-brnich@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103029_292108_63C69DC5 
X-CRM114-Status: UNSURE (   8.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 19 Oct 2026 11:00:03 -0500, Brandon Brnich wrote:
> V4L2 uAPI states that sizeimage can be set to 0 in struct
> v4l2_pix_format_mplane if client wants the driver to configure a proper
> sizeimage. If client leaves this field unset and configures an encode with
> high bitrate, low QP, or any other parameters resulting in high quality
> encode, then the driver-calculated bitstream buffer size (MIN_BS_SIZE) will
> be too small resulting in undetermined behavior.
> 
> [...]

Applied, thanks!

[1/1] media: chips-media: wave5: Account for sizeimage 0 case
      commit: d82b6e16ded96fed680eb0bf511891e3aee3bed5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

