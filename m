Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB43606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 11:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzAk0kDe;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DzTnG4df
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9o70cqjfmJ+ILtoWZJMZhj92oUXzpWYuf4LZOIdoOdY=; b=WzAk0kDeaLi9KPq46oSdQy/xDv
	vp3HfdW7her/BHztuTbrNSeDRIdmMoa+xpwzzoZR555TK6ydtPOxZtwmCb+dVX7dySkCq7ZGdVMbU
	+s5DApiHTKBcgW+pD3QooPINeEbxJEDgDFRJe9Ax8EsRVb4JoVG0K5vVm+lKDRUVJm59EGsQK0ICg
	9WRREFLvjRxTQ7xpCn9SlpWBl5e58B6Gyo6vc1gvcbXVft76vbNCnNYLLavGke1UtINzKyKcd1MxV
	P0V1W2S/lYIau/TG9UHUT1RFi2kxrHAtj6I+JGSmLOb8cUddLbRIdZTtntXKZR1Ia88uWCKywSpsn
	F5ad4/zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxNZ-00000002Svm-3DIo;
	Sat, 02 Jan 2027 11:34:33 +0000
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com ([44.246.68.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjxNW-00000002Suf-2Pik
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 11:34:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798889670; x=1830425670;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9o70cqjfmJ+ILtoWZJMZhj92oUXzpWYuf4LZOIdoOdY=;
  b=DzTnG4df+UUm8OUtM0QfXyGcHiCOQA9cCAchkTT9mi6oDSlFes0vHoaK
   FsTA8Nk3aINoVLw4CVg+yBPgKwO9+EgZyRZxHmrP1xe1xuNVQPBZZNmzh
   umYFpgVpiLYM/Q2TFVVBpzBTFC9rqx5rcZlkGnAGG2/e2pM0P7I2MK8vk
   HnLlX+CaUb2xsIMd+5sOYuvJmi448xeZ9D7udapdrtdlt1/l86W9ZyAEU
   e5UXVa/OdHrBy3SKp0ICn1QkjC3613zQyikRgl4k2vPMSvnHENif34wbf
   Kxj9rakAl7eVP7FCB4L33oi+KrOoBlKoCsLluN3yx3kqZVzYzxB40ji+Y
   Q==;
X-CSE-ConnectionGUID: RckKQI26Th2JKe1fjiMdgA==
X-CSE-MsgGUID: 1IDKzM6SSBemiLQmqh2Xkw==
X-IronPort-AV: E=Sophos;i="6.29,142,1794873600"; 
   d="scan'208";a="38543308"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 11:34:26 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:9626]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 7a1424c9-b1a1-46e3-a498-aed49f8d2225; Sat, 2 Jan 2027 11:34:26 +0000 (UTC)
X-Farcaster-Flow-ID: 7a1424c9-b1a1-46e3-a498-aed49f8d2225
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 2 Jan 2027 11:34:26 +0000
Received: from dev-dsk-siakmun-60002.pdx1.corp.amazon.com (10.191.224.191) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 2 Jan 2027 11:34:25 +0000
From: Zhuowen Chen <siakmun@amazon.com>
To: Marc Zyngier <maz@kernel.org>
CC: Thomas Gleixner <tglx@kernel.org>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Radu Rendec <radu@rendec.net>, Narayana Murty N
	<nnmlinux@linux.ibm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>
Subject: Re: [PATCH] irqchip/gic-v3-its: Release LPIs with unused PCI device MSI domains
Date: Sat, 2 Jan 2027 11:34:15 +0000
Message-ID: <20270102113415.95954-1-siakmun@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <87o6a1fldy.wl-maz@kernel.org>
References: <20261231012016.76912-1-siakmun@amazon.com> <87o6a1fldy.wl-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_033430_675492_CCE1F98D 
X-CRM114-Status: GOOD (  18.71  )
X-Spam-Score: -13.0 (-------------)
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 16:46:49 +0000, Marc Zyngier <maz@kernel.org> wrote:
> > GICv5 allocates LPIs per interrupt and is not affected.
> 
> Is there any scheme other than allocating one LPI per interrupt?

Sorry, that was badly worded. I meant to say that the GICv5 driver
allocates an LPI only when the interrupt is allocated. The v3 ITS driver
reserves LPIs for the whole MSI-X table from the beginning. I will reword
this in v2.

> > Fixes: 713335b6ee29 ("irqchip/gic-v3-its: Implement .msi_teardown() callback")
> 
> How can this Fixes: tag be accurate, given that the quoted commit is
> not doing anything on its own? It merely introduces a helper that, at
> that particular point, is unused.

The callback is unused at that point, but the same commit also removes the
code in its_irq_domain_free() which released the LPIs when the last
interrupt was freed. Since 03c298760ed9, they are released with the domain,
but PCI/MSI retains that domain when MSI-X is disabled.

I reproduced the regression in QEMU with 40 vfio-pci functions with a
2048-entry MSI-X table each. For each function in turn, I enabled four
vectors and then disabled MSI-X:

  28026cf2dd84 (parent)   all 40 work
  713335b6ee29            fails from the 29th on
  with this patch         all 40 work

So I think the Fixes: tag is correct.

> Irrespective of that, how is that not breaking the nvme issue reported
> in this commit changelog?

The issue there was that the ITS driver freed the its_device with the last
LPI, while the MSI domain stayed. As Narayana explained, the MSI core now
removes the whole per-device domain, which calls .msi_teardown(). A
subsequent allocation creates a new domain and invokes .msi_prepare()
again.

I ran the test Narayana suggested with this patch and an nvme device using
5 MSI-X vectors in QEMU: 200 idle resets, 100 resets with reads running and
30 driver rebinds. There were no I/O errors and no lockdep or KASAN
reports, and the device got all 5 vectors each time.

But I do see a downside: Now we free the LPIs when nvme is being reset. If
another device takes the last ones in between, nvme may get fewer queues,
or the reset fails without INTx. This is the same as before 713335b6ee29.

It may also trigger the WARN_ON_ONCE in 713335b6ee29 earlier (when MSI is
disabled), if the number of MSI vectors is not a power of two. Thomas'
patch [1] avoids that.

Thanks,
Zhuowen

[1] https://lore.kernel.org/all/87ik14kdrf.ffs@fw13/

