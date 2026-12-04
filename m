Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E93606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dc77xYEO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=i/NJnFfU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MsHjeFFW+WXlRs20bKe554Yw7qWEeQFptE4/wgLeUSk=; b=Dc77xYEOQAcu2/hVCjls3TMnRy
	kYhPN+Cg04N6s1o1cVsPXv5CVcROSwmwMXUUGUaC6/x/cc8SwHd6INWCAB6T+Dnyyf79j4034Eoq1
	LYDGhPwmW1I0EbUMIq6NjB9U45ryTK4B2YOcCWEmGQIjAkNgne8zP2+dtJbkiCbQtnGo8XYITijYX
	5K5IC9Ug50OMMyUqS0r9mfsHo5QV7gnr3AHG5AiM/P6duWeNIBVhc3fkkf0p7qaisZC6SIStFX9AE
	fkngyKfxJhSrbZOheKudIbKb7sjcrgJDB0mWq6EO1Is6eOl6pr8ZzdlOMjor+Ntim4phECIqMbAVt
	cuRVH28g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRhO-00000000APS-1RMN;
	Fri, 04 Dec 2026 11:44:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRdD-00000000AGq-1YPr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:39:26 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 782D114BF;
	Fri,  4 Dec 2026 03:39:11 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 969533F632;
	Fri,  4 Dec 2026 03:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796384354; bh=DElwPcJKvxXXBxs7aWozu4uy1kQUyzC6opb75sLI2JU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=i/NJnFfURZgg0WTz0VZYldQvgN2nOYbDhyk19B0NCbOP4aQmYH3DLaLCmH9IeR4Mk
	 F/GvD3ueuFSVzQTTGBO6vUpCOYU0P6yl1MJRz79hscb9KZ+DA0dIzmeVwhyHBb4WSm
	 WIJQ8F1u8JNZXHw7Kr+GL7D4sxIEOf0u6vGr7SVs=
Date: Fri, 4 Dec 2026 11:39:09 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] firmware: arm_scmi: Lock powercap state updates
Message-ID: <axKmXaNYFeFEFmyS@pluto>
References: <20261204111428.1004885-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204111428.1004885-1-philip.radford@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_033915_554127_C6ED1012 
X-CRM114-Status: UNSURE (   8.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:14:27AM +0000, Philip Radford wrote:
> Hi,
> 

Hi,

a quick one Philip, no need usually to add a cover-letter for a single
series patch, unless you want to communicate something really verbose
or, say, test results...if it can fit within the patch commit message
and eventually the offline comments under the --- area a cover-letter
can be avoided.

Thanks,
Cristian

