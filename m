Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F07606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zzUclFux;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VnvUuC4K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BrFTXKFIclpHMY4CSrEa3uyu5f2lx0Fz9GPsMbiY6OE=; b=zzUclFuxU7j6J+
	YPc5jPFvOJqsaoKr97K3ZdArbdRc/3Ng4/u2o543KhHVhjLjRUovh2ugSq5+4rbrX2wHjZd7NOas2
	lrfxXqSeBklyzcHUmQ37XzEmySS4t8tHspyDljN7Xwd6ZE6BTbSME7gR+ZAso9f3javHEfzSxKE4z
	74xk8S5vxn3oW8F/kxFWTuxMZsDTZW223MnQYo7OAysiOYynl1MHJdtATnukxTV+/xOOKc1fVh8uY
	tBtoluiAFkjXSbgmAetHLKE8g0hjiTJJ6UzIXy9AgUHA9Un8USPfaeOBMapMFDDlimz3wMB3HvfqG
	tB+Xp/MAoVUTx4V7ckTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqmu-00000008XYX-1EX3;
	Tue, 08 Dec 2026 08:43:04 +0000
Received: from out-160.mta1.migadu.com ([2001:41d0:203:375::a0] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqmn-00000008XXa-2skJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 08:43:00 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=RmN76hfD+S4Sg064PBjcOqTYYeAIBkFXq3qaxjAaDNE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796719373; v=1; x=1797324173;
 b=VnvUuC4KVWZQJ5LlR4FLbsz4p2DuHkXZlQ5Jq69LdX8bHphQt9KQSTR/ipoSr3oZ+wUPihcE
 5td+Nh0sc7OFqMLVzM3yiB9HvYZlkl59AnhjfzPTuPz05uV/HDYir/puMPzJdETbEI+iLy7gPVf
 amZUzIkzxh1mmY+Cbz+vfrVM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 5bcc7edb5b15fb52;
	Tue, 08 Dec 2026 08:42:53 +0000
X-Mizu-Trace-ID: 5bcc7edb5b15fb52
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ddd3312-bd09-4a9c-8797-e3cb47d82c6b@linux.dev>
Date: Tue, 8 Dec 2026 16:42:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] irqchip/gic-v5: Replace the dead linear IST ID cap
 with a build-time check
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Zenghui Yu <yuzenghui@huawei.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 lpieralisi@kernel.org, tglx@kernel.org, radu@rendec.net,
 wangzhigang17@huawei.com
References: <20261207081554.404-1-yuzenghui@huawei.com>
 <86h5gpwgtm.wl-maz@kernel.org>
 <6b898874-1707-4a6e-849b-791cd83648c0@linux.dev>
 <76cdf44c-48d3-4ec0-b018-edcb8e742f79@arm.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <76cdf44c-48d3-4ec0-b018-edcb8e742f79@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004258_939887_89B51C60 
X-CRM114-Status: GOOD (  16.12  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:33 PM, Sascha Bischoff wrote:
> Hi Zenghui,
> 
> On 07/12/2026 15:23, Zenghui Yu wrote:
> > Hi Marc,
> >
> > On 12/7/26 6:00 PM, Marc Zyngier wrote:
> > > [+ Sascha]
> > >
> > > On Mon, 07 Dec 2026 08:15:54 +0000,
> > > Zenghui Yu <yuzenghui@huawei.com> wrote:
> > > >
> > > > +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> > > > +          GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> > > > +          "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
> > >
> > > I think a separate macro turning a GICV5_IRS_IST_CFGR_ISTSZ into a
> > > number of bits would be nice (every time I read this code I have to
> > > work out the meaning of the "+ 2"...).
> >
> > Seems that we can use the GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE()
> > helpers in vgic-v5-tables.c for this purpose.
> 
> I think it makes sense to pull those out of the vgic-v5 code and into the shared arm-gic-v5.h header, if you don't mind?

This is exactly what I had in mind. Thanks for your suggestion!

> > > Other than this nitpicking, this look OK to me..
> 
> Same!

Thanks!

Zenghui

