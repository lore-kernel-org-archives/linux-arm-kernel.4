Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F214606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4GHYqRu/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nnlGE399
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zqarjqD8PQbjMxBoG9/0tsuRMdKv2DaWf4Cye/JTZx0=; b=4GHYqRu/mBhnB+7r0tYdTwU5Z4
	ZWWGDng97isqs49EXHgSpw4lrsuQ1oBOqoPTj2Hr5ZRU5lbrROY4TYWitRS5Po4PVLpLDokcoAAjl
	wih2CH9QowfLg00yxk2wL+EtkIOKnEZQwPGZAzJ3bhNAm9wuhD55gTnfIFPSiDi7y1jKCnFAHLGyc
	MUVhlWo+P1xaNSS7wnsDWBNNlT/Lwg0oCk0VxXObZkSCGVgeNMeztm2nJNeAYPXH+sWx+36E8FBeM
	IEmjjDzWRG+C2LPx6Fn1bK2nqQRI4xzve5r90FQ3v3jaW4zUyTLrnNlRNFvUiCpLulUiC657ZAK8d
	4XNwZocg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxRE-0000000ARR8-2eMm;
	Tue, 22 Dec 2026 10:49:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxR9-0000000ARPy-3vGx;
	Tue, 22 Dec 2026 10:49:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48B39152B;
	Tue, 22 Dec 2026 02:49:37 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C611B3F628;
	Tue, 22 Dec 2026 02:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936579; bh=HKuHtm2jjAvoJ4iUG4wd8xH3qwL1/dfn5qx49DPvj/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nnlGE399kotdt7clcKtyyL9N7Td7iOk23c1Rr7/TwebBawdmE8UgeeXRmxfvIOPsp
	 b0gQmAaRkaENMf9nN3d78GWqI8PQ1wU1ALGvdxrBzPWOHDN8wMRpQrKP6/s9MJW8Dp
	 xDb4acLnubEgZYGx043n8ZOffCWVU9w4a02SqWXM=
Date: Tue, 22 Dec 2026 10:49:29 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firmware: arm: scmi: quirk: Read all clock rates on
 Amlogic
Message-ID: <aypVudtw1TiCJU6K@pluto>
References: <20261221215848.1182615-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221215848.1182615-1-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_024944_014631_1A078801 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 09:58:48PM +0000, Lucas Tanure wrote:
> The kernel reads only the first rates of a clock and then the last one,
> which should be the maximum. When asked for only the last rate, the
> Amlogic T7 firmware returns a wrong one: 1704 MHz instead of 2208 MHz
> for the CPU clocks. The CPUs are then limited to 1704 MHz.

Hi Lucas,

> 
> Reading the full list returns the correct rates.
> 

This LGTM, and since your last quirk was needed also on Rockchip devices
at the end, I double checked this issue on a Rock5B and it seems immune.
(at least on the FW I have...)

Anyway, since your previous quirk was instead needed also on Rock_5B and
there was no way to activate the same quirk on multiple systems with the
currennt quirk framework, I made a slight modification to the framework
so as to allow for this AND I have also re-ordered quirks alphabetically
as suggested by Geert recently...

...so in a nutshell, to avoid conflicts, I will include this quirk into
my Quirk rework series that I will post soon.

Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian

