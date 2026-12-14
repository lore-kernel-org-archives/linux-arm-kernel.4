Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5EE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gXamWe9n;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AD/Hd3lU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u97WDT6g5wmK7VK4B7UdQS+EMs9JimP4xZq8VOuInHA=; b=gXamWe9nlg6xy2
	9zbi3U8AZmwmkWFE6zkMGi9VOMZL9P+B7TY9E3ue9wDzrY9Rbs6SuBuHPpSEoJmegPCKXc1eyevuZ
	0goByPpj2548+znh+sTWTq61A/jXPpC10NMCEzQmr37NATiq/nmEB4I9M6I8d2qoYBv7DKol6U7Bj
	Argysg4RK3GoSF7O0aEHz4zArvzJCnGNwS5Nm5VqFX2Cz+rXRPARFfWe5yQYA7EHF6eLuAdgV0qJW
	oCaUMMz9lZmbrO4PkE4MZB1JjRfgugblJKqv6slKGa+htIKOXlfQlZdRrMXNZ6ewpjhKfmF2xSNyG
	KwNymeunrBPO6Oe4lmGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4WN-00000007Q8G-1hEF;
	Mon, 14 Dec 2026 11:47:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4WI-00000007Q7t-2BkT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:47:10 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F19681476;
	Mon, 14 Dec 2026 03:46:45 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B5883F632;
	Mon, 14 Dec 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797248808; bh=I4UxrIcmbRqud/IOgqmsLNRXOPu+G3R/MohymTnXtLI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AD/Hd3lUmYILsdTL8IL4pjADFml08viRdJ9LwZcTi7xuHKT0sBB04ak2OkYalJOeW
	 3vgb+gObF/BSgSktFsG0yvGpCRoivEkZ6HiuJj/+xtlD1fMUD8tQ31ke6816pC/FI8
	 QUbQPyLBwL0o+m7b3IaacR0so5qVq9eulv8+ekbE=
Message-ID: <f411f718-3f4f-4451-9f17-1edfc4263150@arm.com>
Date: Mon, 14 Dec 2026 11:46:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] serial: mps2-uart: unregister the UART port on removal
To: Lingfei Cheng <chenglingfei@foxmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: Liviu Dudau <liviu.dudau@arm.com>, Sudeep Holla
 <sudeep.holla@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-serial@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 stable@vger.kernel.org, arnd@kernel.org, paul.gortmaker@windriver.com
References: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <tencent_07BB8FE7242EFF8704B2050C5A2751740305@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_034706_671041_CBBCF1EF 
X-CRM114-Status: GOOD (  15.32  )
X-Spam-Score: -4.4 (----)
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 12:21, Lingfei Cheng wrote:
> The MPS2 UART driver suppresses the sysfs bind and unbind attributes,
> but its platform device can still be removed. Without a remove
> callback, devres frees the mps2_uart_port while the UART port remains
> registered. A subsequent open of the tty can dereference the freed port.
> 
>   BUG: KASAN: slab-use-after-free in uart_port_activate+0x76/0x180
>   Call Trace:
>    uart_port_activate+0x76/0x180
>    tty_port_open+0x152/0x280
>    uart_open+0x39/0x80
>    tty_open+0x26a/0xe40
>    chrdev_open+0x1d9/0x500
>    do_dentry_open+0x490/0xcc0
> 
> Call uart_remove_one_port() before devres releases the port and remove
> the corresponding entry from ports_idr so that the port number can be
> reused.
> 
> Fixes: ce87122911f8 ("serial: mps2-uart: make driver explicitly non-modular")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---
> Tested on Linux v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
> platform device. Without the fix, opening the tty after device removal
> triggered a KASAN slab-use-after-free in uart_port_activate(), followed
> by a page fault in mps2_uart_startup().
> 
> With the fix, the tty node disappeared after device removal and open()
> returned ENOENT in all three runs. Repeated device registration and
> removal cycled through ttyMPS1, ttyMPS2 and ttyMPS0, confirming that
> the port number could be reused.
> 
> A reproducer is available privately on request.
> 

I'd like to clarify a few things:

- This driver is only used on a NOMMU platform, where any code
  can write to any memory location, so the security impact of
  this issue is likely minimal

- The only platform that uses this driver is deprecated and
  scheduled for removal [1], with the driver to be removed
  afterwards

Remove callback was dropped by ce87122911f8 ("serial: mps2-uart: make driver
explicitly non-modular") following report [2] from Paul, so if that is real
issue then other drivers could suffer form that as well. What has been done
to trigger platform device removal?

Cheers
Vladimir

[1] https://lore.kernel.org/linux-arm-kernel/20260908152808.3928630-12-arnd@kernel.org/
[2] https://lore.kernel.org/linux-arm-kernel/CAP=VYLopd8erCP9J9cTyZ+YubafKjWi3bHQp-swmyfyn2eZ_Ww@mail.gmail.com/

