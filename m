Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B158B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dmmt2X4h;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=reuAe/r6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=; b=Dmmt2X4h0TezdYTwolW1bDs75s
	zrZ50qBTGarLjtecSzNd52BfspWTLPQuUGtAE6VkhHMyrfUn9tk8BA/V9tKRq1fMnqYackoYxVT39
	ciE/XbmPJUx03yurt+VxEAiJK2LggHpREU+CPhHykWIOIH001885RpfQP+VLvp2iIaHzAzIC+5tZJ
	RspyItxXcnTEQLvw0aoHxnX+VDI7ShgIgqSPFNTwhtPRmKZja6kPTAVqvQBQnH9j0sKVaRId6tqim
	zHPRfvlWjWFuqlPxP/vbajkT/y/6kZMIuC6ZPEmh4ygiBx2t1KIe1j2HMajMG7v/PWuYV2FGDO/ue
	hXDgKLMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5xt-00000005aWE-2TQf;
	Mon, 30 Nov 2026 18:19:01 +0000
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5xo-00000005aVE-21XI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:19:00 +0000
Received: by mail-vs1-xe35.google.com with SMTP id ada2fe7eead31-7d2c8141dc6so5666827137.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 10:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796062735; x=1796667535; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=reuAe/r6Spd1yUpoigmvtXUaKtr8Y5XgwZr74EB1+viNxC+b9KP8v+08E7KYc0nieU
         4hy7rYK4pcYjzG6YIKTqpEIILHTWrG4nprNG3CsHxYzf3c5uU3Z5YcrInSqnfDaeXA+c
         MmR+Dus8F+oM52JO59MxkCKaz1iHY0pcLlzAyUDL11ddKY465sKRQzgUeAWsCUHCn7A8
         xUE+RyOS64R7ky6VB3JMSzGPVuCRgxPrr0yCXeJXtfsFrZ9KFJMi8oecdx5gSuS3lA8h
         4IcPFqhlYgFArIc47PJ8ch/zEm98msoHCSvhyZyEIYwxJC8sHd0SRHN5QeuoIKu/+9nV
         AiDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062735; x=1796667535;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+c4RZ3vo8SO9X0pxJ3700Gf0HIyv2WXo1wwgC9UlHE=;
        b=Z1yIQ1bCjiz/Vt5Hafq0MotAmar7xl9J/hZGQxmTEpsgLyRSrx0Lgmvn1lMFKmWM+f
         uy9cUFoDnYaVyEF4TN5wEeLSNtKNsoAA6fG6344yQiqbpdaUNpslAgRwDKA8m4SsTk/X
         t1qdgbifMlClWCbXmECQ+ZwiClquGxCGmr7+0K7QwQda9+Riy9Oaym4EgCQRHdg5WDGQ
         dEZQRvAH9QMzScthTq75/yBR7L7IP+eBfvOrA53tWWOEdJ0qWvRRK5t9jejFPwZTTNTL
         Pi0qG7e/XgF8sRqeBz4jvL7QYTDA8XpVhw1iz5xJ309VfGVAcX8+3oLqoW7aTVG5noDz
         xlLA==
X-Forwarded-Encrypted: i=1; AL+hErFioL8zOmBcLgAk31Wv/DIYESG456DmxZRw34iVyu8/L/ILHwqdrrHWcG6GPDAekp4MU6/K1X1m2lrI7q/R3PjA@lists.infradead.org
X-Gm-Message-State: APuU4Z97jp4OXGmz3MvZd+WuYbB585jCWMDVaThdXp1MnoQfbQH/ILWy
	oqWDNfQXMbsAe8gP+MWDuxEJmeeZs1Hey43ULfCEFRgWOCZb818z3oELLm8eMdA6Cg==
X-Gm-Gg: AZFdTZfITlEyzm1q4eOajhM+fTkfQm24y0T9SQO6hU793wX3+ipfZVIeiCRtdt/kXqT
	5hERwmzchyneTnh7ggpO24UTDaWq/dv3qg5CVYdxRe/jFXTCjFMz6CvlSfSy0EQgTeVqQb28oKg
	J+x6BYXJ6B4+4HTZ9eKDVuOMxfpR21/wiEh6++Idc9ILhzzX6ufTtKsRtAHwhYFkJ0XnbiKT700
	cNO4ziAYdfvT7iq+/Cv1iGSrOTSR7nUObZIDcZ07EfsKyMijKpqYUCqDz9b84DzcKpSaC0K38JX
	wC4APqa3q1hj63lKoq09x1Ktc8gkqcPuYkGVf8n1jUATHorla09lT7HWEJMYTt8gLaDI7omUxts
	RB7roNxQ/uGcT3MT2SZlAkONQHxfbIdJyvs6iB+5yqTroRBSIuUhwYQ+mT69ZWx7sgVaIKPj5DR
	V9lk5YKoA3+FSHjAbaOGpqRq9Y8nk2jwZzn2cYAp5BNRtGKY0DdfX9EbbfB8FMOQcYObaD68hN5
	AkkobupdziNGESmuv05jBZIkHQDWPgrAI3OHMWmz1kB9kmMBgmMcvUNSG81ttdkH3vRVYh8Z8ch
	anOdbStUsPu3oTKJp+7dJshuXAA2g1bHzXTpzdZ8bUD4vi1G+SwuIx8l1wfupa0AraMZ2HE8x/Q
	yTvAwyPgI0VlTeRrU1w==
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr22462589137.14.1796062734302;
        Mon, 30 Nov 2026 10:18:54 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm297000166d6.1.2026.11.30.10.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:18:53 -0800 (PST)
Date: Mon, 30 Nov 2026 13:18:52 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101856_788219_73244971 
X-CRM114-Status: GOOD (  16.45  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:48:56AM -0600, Ryan Brue wrote:
> Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
> with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
> with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
> spin_unlock() around usb_gadget_giveback_request(), so the gadget
> function's completion callback now runs with interrupts enabled.
> 
> That breaks the gadget API, struct usb_request's @complete "will always
> be called with interrupts disabled". u_serial's console relies on it:
> gs_console_complete_out() takes cons->lock with spin_lock(), and
> gs_console_write() takes the same lock with spin_lock_irqsave() from
> printk, which can then interrupt the callback on the same CPU while it
> holds the lock.
> 
> Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
> it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
> the interrupt handler disable bottom halves."). netif_rx() then finds
> softirqs disabled and leaves them alone, the completion callbacks run
> with interrupts disabled again, and the softirq netif_rx() raises runs
> at local_bh_enable(), once the lock is dropped and interrupts are on.

This seems like a strange approach.

Yes, interrupts certainly should be disabled when the request's 
completion routine is called.  But why explicitly disable bottom halves?  
And besides, doesn't spin_lock_irqsave() disable bottom halves already?

Also, why should a networking gadget depend on some particular BH 
setting when the completion routine runs?  Different UDC drivers will 
behave in different ways, and the gadget driver has to work with all of 
them.  The only real guarantee is the one stated in the API, namely, 
that interrupts will be disabled.  If the gadget wants more, it has to 
take the additional actions itself.  The UDC driver isn't responsible.

Alan Stern

