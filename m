Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2348A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FaEvZaQd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeCM9u3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oYHLewbXuVnxnmixhYfkzyB18oKFUbGS8D6s8m89ZSA=; b=FaEvZaQdFJyhOlpTMhZjIPiqhQ
	jUEbLljtZJfKlfwi3IR5gL/yVonX7/PODZ8rttxnrX5wK1M/lTKPbY6coyjNxdtTFIkRBbb2ib82V
	wwBgRUYp1ShuU2Q8/cJTWAwnPZOdl2f+vEdwXYKFRpFzTYnV5RG8eIROpTrJoHU6PlMbcGTiCKhuY
	3i0mMIkxNZnfYtiJ4WoXQfgY+XAsd3jNSYdcapUGQJzY2ILk3kuCc+jt29/kwtBTw5trWIp+Sup+R
	i1XNgHQytX+eUjjkz27gWUH4hbKggXVO0gnQFMuqN3tRw851tecesPHoOjEKgTxQOvwaga8S7CVDI
	1rAiwQhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq1d-00000005gJX-0iBP;
	Sun, 13 Dec 2026 20:18:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0a-00000005ets-04M4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 400E7612BF;
	Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCFA1F0157C;
	Sun, 13 Dec 2026 20:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193042;
	bh=oYHLewbXuVnxnmixhYfkzyB18oKFUbGS8D6s8m89ZSA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GeCM9u3Leg66V3PKGLscdNpR1iiUWg8BdHEDbR1mocWBV3SbmSTbOUI1MqexBanCQ
	 kwNwJ4onZytbfot7gjz7A+yOIm2Of75f0+u/fcsDxmxID4RHPLmbz6Oej86zuFqTx1
	 Y7OopW0qaJG+ZN8bDCmezgL84a+q2FnQZrP70B3YATd/5xIe73D58+XdRez118WWHI
	 Ml9+y3LSJsvrgNZQ1XOs8uUJIsDOCI5SVO70HhBt7Pu6/caOH9Uj54rWgptx3S7Cun
	 I3vSDmqZxCoGqd9CkY65qKv9OwCnpVVFe2K6+1Q0JL/0vKOhA0n586Vc5unYgkWcLM
	 vKGs90GgdnkDg==
Date: Sun, 13 Dec 2026 20:17:16 +0000
From: Will Deacon <will@kernel.org>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Cyprien Laplace <cyprien.laplace@broadcom.com>,
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>,
	Ajay Kaher <ajay.kaher@broadcom.com>,
	Alexey Makhalov <alexey.makhalov@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Mark Rutland <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Message-ID: <ax79TPglCJCb-l2_@willie-the-truck>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:08:35AM +0100, Arnd Bergmann wrote:
> On Tue, Dec 8, 2026, at 08:00, Jerrin Shaji George wrote:
> > Notes on the design:
> >
> >  - Detection: VMware's arm64 firmware does not describe a balloon
> >    device in ACPI, but it identifies the hypervisor in the ACPI 6.0
> >    FADT Hypervisor Vendor Identity field as "VMware", the same way
> >    arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
> >    and the driver returns -ENODEV unless it reports a VMware guest.
> >    The hypervisor does not implement the SMCCC vendor hypervisor UID
> >    call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
> >    version adds it, vmware_hypervisor_detected() can check it as well,
> >    as Hyper-V does.
> 
> I think this is currently a show-stopper. As far as I can tell,
> the vmware on arm64 is only a technology preview, so I would hope
> that they eventually come up with a proper interface for this.

Completely agreed. There's no need for us to bend over to a broken
interface for new functionality, so please fix your hypervisor if you
want this to work.

Will

