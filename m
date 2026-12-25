Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7A2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 21:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sz33lRFd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtGF19SQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=naoj8l5OFIZVXEBgbIHXHm5AOT8yqg3b34bN9SHfA1o=; b=Sz33lRFdwleq7JbI6qMFrumuRT
	uGOZafnXgqAyN5NjemY9ITLfZTuITwk7zETL5qr2oHItGUArpKx3xEnNxiMsCGJOM4t8jGi+yRvz0
	xmbDkjwPdTuyzkxNWDSsO0aKeudyRtSBe71IJ3R2IcYs6EJ0mNSi/RvokU204SfyLLRdfIaBgTJ+2
	Va+TViD1nc6UGPTcs6coE4jzPeRQ4lKt0evt9Ec1ddHaDZkz7Pk3RPkxPQv45iVw3yZ9jZbvv4cXU
	RWoH38qzXwfkW6C0qQPjsDJ5SciynIR+06tqyo5lCwdurFXJ8zXjqJ37SzKoou4pDJmqR+8BZM8R9
	wlBU6OCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhCYN-0000000Gl9a-24G9;
	Fri, 25 Dec 2026 21:10:19 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhCYL-0000000Gl9U-2KDI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 21:10:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D94D24067D;
	Fri, 25 Dec 2026 21:10:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EC11F000D9;
	Fri, 25 Dec 2026 21:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798233015;
	bh=naoj8l5OFIZVXEBgbIHXHm5AOT8yqg3b34bN9SHfA1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dtGF19SQ5chyX0drMgYLvYhqDmq3r9xT3PbvG4ht221YSlrYnB1jl609ylpA7xeGg
	 Q2t3efMSUZ2DqeqIlbR2Wea4Q9gkLQ3h5pIvj3uxC4P5yZntFsxQ5+tfSNw8FW1KZh
	 TIHwL3LnsB2zFZxhTfdP1hYbUJ82B86EuObMXKMD+6UQ7Szx2M75guwrz6hVJYEGIl
	 sb7lNgjUKHRNMkgA7jlLk1OnrNH4WWiERn94yfw8mANMtt+AQn89lZP5Z84CzGFoDQ
	 2B1GJ+sRkFSKC7eSM2LNkIQahjdcofhU3kpL8Co6A161+qMcIDxMPDnlBFfAvuK405
	 SlnztI5zrWdlw==
Date: Fri, 25 Dec 2026 22:10:12 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Thilo Zirnstein <thi.zirnstein@gmail.com>
Cc: michal.simek@amd.com, linux-arm-kernel@lists.infradead.org, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RESEND PATCH v5 0/2] i2c: i2c-xiic: fix clearing of bnb irq and
 waiting/ clearing while atomic
Message-ID: <ay7bm3YlvZ4XmXTv@zenone.zhora.eu>
References: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216110032.351321-1-thi.zirnstein@gmail.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thilo,

> Thilo Zirnstein (2):
>   i2c: i2c-xiic: fix clearing of bnb irq
>   i2c: i2c-xiic: fix waiting/clearing while atomic

pushed to i2c/i2c-2.

Thanks,
Andi

