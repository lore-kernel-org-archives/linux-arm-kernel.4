Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D42B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  1 Jan 2027 01:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bj8pXokO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzMEixXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=; b=bj8pXokOlnY6TweV+Kg9NeaRzH
	jfFcna5UV9RkjoY7YMl1jyGpWGW0GUdFwuGXGpXGHAtx/rLk1J9lnKiDcEfCNfA5GgtG5ADBaSh3x
	SDi0JVwxmEyLDHLIoEl+2XiSo7/5YvXWR7T+oh5yrb+zkUbkhpU7xrFqbbdTJ0yS/mqrTDn7pUeJK
	BsvIyaAJBOoCMWYKHWvQBv7NsXTZzqMalyuXOonW8uZ/3CLs2w+Sgp9vwLllJDiKdGHV/GUN/sGxi
	wMri/O5EV2wl4atDvHFPkuqqJAXgKwlZYBJxDvy3lw3sk2kAaoFwhIBs9A6a/j6WypE/joq2NvLWY
	aOe4iF6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjRMX-00000000oPL-0k0J;
	Fri, 01 Jan 2027 01:23:21 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjRMU-00000000oOw-1Ni8
	for linux-arm-kernel@lists.infradead.org;
	Fri, 01 Jan 2027 01:23:19 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-926613a5cf9so31637106d6.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 17:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766596; x=1799371396; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=hzMEixXJ2d/5yDTqnj0PV4yv3A5uxOFb/eDr1DZKZCCkEj4/LbU20KupeyGLrRmTEB
         PB71F7e6NHU1TO8Yyva0CN9K6pUwcJYIPl52dQLteCaPa3UuEp41lEI7iulMsXn5UVm3
         1gbXFaATZu+yrqPUMznZBcwZt2QRUA4PaA2syDoGlGdtq5+DbzDTVHEqSKJA6RbEgtSI
         jgp0mmldlGYKxLRiRPUOYTlGX/xilYAWm7TE+9ZEEiq7hBUUK8nf5TvMpTyJiY0+wPvh
         HsSACf1TXX0jYq4Jy8hRg/1cEUJ3Nx4uvC9W0RZ4mVSsq7qG9XrhvxI/sDPrOp9gFJGd
         ZOqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766596; x=1799371396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0FVzyiYfr+AWzhjEQk1GOs0C7SzGYdOd73EErI+dL4=;
        b=1pUwElF3HHjcD0EavK2neJ5lf3UnUszliSdmslFFqgZLgRdo7J7A8S86BtfrypMcUA
         JeGurBIW91CCoDo9giGywFcuehFNFeFSS7t2oz/rPmWxB3CwmIiLw8isNDwKUWcfMuY+
         c7Kv1WRyxwowXiUjKrw6q36nGhyk7RnhGkaX733sU/YpfL+e1ncco5lr7BttjzvXPf4N
         ohRVy3pNszQJn/KVAyB9QvVUta45mlC9zseKA6setgudYJ3NJW9azG5d61lNPOFDP5xj
         YmUFFxEdjgoIUta0MABgano550NBzHTfYAEyydRU58oM/dA1l8DE7NmxdggDbiJcrQXP
         YRnA==
X-Forwarded-Encrypted: i=1; AL+hErFQ/I+MqEaMOiDnuaLXgozrZwdkgduXkAu8kIFcb0eabqOFY6eIWuR1QinCWHaYIOgqTzULG9eZpSwTs6+NTB23@lists.infradead.org
X-Gm-Message-State: AB4q+uGGJAfszYnes/6umYDRZqpadN8G74T/y1+L4SzAUqKJ48wCgeo5
	eMYQ5DsI/6JbjrT7GTtEDO1v9PufveHCMw2y2q7zu58QjQQKTzDU1XSb
X-Gm-Gg: AZFdTZcBRiO0Enj+ZNuIbjIq/q60xolOu20oZFUq/BZwgVkDzEw+gdKpRQqPI+v+iJi
	V+AZ2QnRomKpP3BLMc6MlijdejHnRBVf7mAuf5o8WCkTEX9cNOda21t/zLzBf6kNdeoPwE1fRqU
	j6MiguqfRlK8+ATH8DC8Pfq0DepMKaqJY3NiS/mkarZVoU3GpLWeY6ysCJsjfZfqVC2ZPOXBki9
	sYFbgAk75bE9smUZWLKDM4JgqTnxEtCQYn4Arb4v+ca/fSPg6vxgCqfEj33R+B9S5TqO0iyErVc
	c+CNhlrf0mAR/Mb6PYCaNadycsCbuCDjVTUhso6ruGxnIXPVGRgFs7RycD5g7bmQM8bniuWaoQJ
	4G/cLRLhB9ycrJ+UrwaSgQFkmA8M9wmY288gawi9whjUS3PIjC+Qr9WYFSibwpDrSjaFvPixinV
	nwYdMOALV9y1dSFzZaHW7nzUYwpg7spmOKDUdnj+P9ERoasf7XZhX9ofdejpv7Rs1f9dGjAeS8w
	7QJsMgpLsVS7LKrmfJ85/lXWYFuVv5TV57uV0UzRU1LPjaR/Nu3n4onLIVf9IRbUdDBL9u63oFS
	HD6aPYWyl1rzCoQ6nzTAEPrRzwz5ePeq3OKvKkaLzm5HsJdDfr10MjwmorOSpX0PSwUAMD3/e9I
	chf8=
X-Received: by 2002:ad4:5c82:0:b0:921:d630:9b7f with SMTP id 6a1803df08f44-9249fc311cbmr592637916d6.2.1798766596496;
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Received: from localhost ([72.53.202.194])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm205327216d6.38.2026.12.31.17.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:23:16 -0800 (PST)
Date: Thu, 31 Dec 2026 20:23:15 -0500
From: Felix Huang <akafelixab@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Wolfram Sang <wsa@kernel.org>, M'boumba Cedric Madianga <cedric.madianga@gmail.com>, 
	linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] i2c: stm32f7: reject an oversized SMBus block length
Message-ID: <azb_kenXM-opOY9z@fe-arch-pc.localdomain>
References: <20261228060746.4082487-1-liuwb@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228060746.4082487-1-liuwb@xiaopeng.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_172318_372422_76711615 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liu,

Thanks for the fix. One question on the oversized case: after
setting count to 0 and returning, nothing clears RELOAD or writes
CR2 again. Does the controller then stay in reload state (holding
SCL low) until stm32f7_i2c_smbus_xfer() times out and returns
-ETIMEDOUT?

If so, should this set f7_msg->result (e.g. -EPROTO or -EINVAL)
and issue a STOP so the transfer ends right away?

Felix

