Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB4606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 13:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4tRKjtw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHrTNxSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=; b=t4tRKjtwP97acueRNaCcZsjWWh
	pu+yJ/TiKZDBVUr0QsorEyUhdwqePR0exxXu8HERe8pM7dWT+ZKL3RQ4qEYddcr8LEGfSeIeaawzl
	3n8eFNLwzTtOcmfFd1rZIzPVO5tIBSP/vgxm85qVfaJiRsjTSW/TDBy84QAldqvHCl+Qg3eP5V8Rt
	GWMwJTtohas3cCDrrwEllJPKM+2UqGk/92tnEsgdqtBPOxAfH7S3wA8eXQmQk/BkoLs4wYQ4IKnTV
	Tv4Zp1CXDXlS0/QbSGa7JU1PSdWGxhn+Zu6OqyW8l/YPUuENLROaG6DmbFnQiKN6uZxL+PwHK9aCQ
	JpE+SK1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMi8-000000035PD-438Y;
	Sat, 12 Dec 2026 13:00:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMi7-000000035P7-18VV
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 13:00:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6848060E0F;
	Sat, 12 Dec 2026 13:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8321F00936;
	Sat, 12 Dec 2026 13:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080422;
	bh=J0UhcE6kpFwwn/ThoRXNTlvIq2OaEuaWba4d3vd6P1M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZHrTNxSO35nOff+vVoVDGsYRY067SFEmXhu0LmSNmqz+YR6ESQ3BKtiFm78LVPmqP
	 EFOfA5PHOiaf5SsSKnfPQAJJ/PhHXXDCK1kdNVuTFNjdxDuzoY/O96iWMcJRoi59Sz
	 1WCconMq2Scdl1JMvWet88n4KQzujJOJtQrhDWzSykz8QuW5RQ8YNcJMkXWvMgqMn5
	 QxPImh/AMxZioaOHBFgfcqarUEi1SUcrpcMQgOt+ioWOfc141yp+vUgtowosm/o07J
	 LM86VWX7uGp8SPSai5LDPd3ZLMAjA3ma1Da2dF9N9AgqHQSCfMmjv5eeg1eVhGGIpI
	 gmh4LdD80kIFA==
Date: Sat, 12 Dec 2026 14:00:15 +0100
From: Thorsten Blum <blum@kernel.org>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Geoff Levand <geoff@infradead.org>,
	Masakazu Mokuno <mokuno@sm.sony.co.jp>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Mackerras <paulus@ozlabs.org>, helgaas@kernel.org,
	Nicholas Piggin <npiggin@gmail.com>, sourabhjain@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 3/3] powerpc/ps3: use put_device() on
 device_register() failure in ps3_system_bus_device_register
Message-ID: <ax1FXzrm09qRBKzU@kernel.org>
References: <20260904171610.3342398-1-tarunsahu@google.com>
 <20260904171610.3342398-4-tarunsahu@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260904171610.3342398-4-tarunsahu@google.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Sep 04, 2026 at 05:16:09PM +0000, Tarun Sahu wrote:
> As per the kernel documentation of device_register() function, it is
> important to call put_device even if device_register returns an error.
> 
> To follow this guidelines and properly release the resources after
> device_register() failure, call put_device() instead of kfree()
> 
> Also there are in-function-defined struct layout which make struct device
> (core) to be child of layout-child's member (layout.dev.core). Also
> definition of struct layout is not unique across functions in the driver.
> To be able to free struct layout's dynamic allocation via put_device we
> need to make sure that the core's release function must call the free
> on parent of core and the parent must be at the location 0 of the struct
> layout which will inherently free struct layout. This is to not
> complicate the code and keep it as it currently implemented. To check
> the location of parent at 0 of struct layout, I have added BUILD_BUG_ON.
> 
> Fixes: d4ad304841a9 ("powerpc/ps3: Fix memory leak in device init")
> Reviewed-by: Sourabh Jain <sourabhjain@linux.ibm.com>
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  arch/powerpc/platforms/ps3/device-init.c | 83 ++++++++++++++----------
>  arch/powerpc/platforms/ps3/system-bus.c  |  2 +
>  2 files changed, 52 insertions(+), 33 deletions(-)

LGTM

Reviewed-by: Thorsten Blum <blum@kernel.org>

Thanks,
Thorsten

