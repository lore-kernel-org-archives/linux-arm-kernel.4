Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299BD606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhEdgj1h;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=GVazz3fk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; b=EhEdgj1h7FYoXsshE+LOTiNS/C
	Pv1StwwMcZQhxws4pxADQhlGrYOpQbvPeHoq1fAwlrtNRLajO7w+aSwUfAYhpqJ0GZy3fmT+7t1Uj
	cmlu/RNkY9xn8J4F349ONJVSD592AFtC+TCHqRd5QAH5qR4WCM2DlLjxt0at18lKJ8pw63cCoTCKQ
	J4qciggde6C4lYhIDeVqLRAfENW0DH5yqDV+Q9IOFtIbLgqNkfBKauIVwbj+Ha1YWD2CBViMyWhfM
	TIz0Iib7Z5KZOmUL1FKt9N0ylbDidPS8IpZQLpZTkGyorQLMxcSEmBj5uFhGuN1tAHmiftWn2Smo7
	Wbw7+CJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsGZ-0000000HGU0-1PiT;
	Fri, 11 Dec 2026 04:29:55 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsGW-0000000HGT0-2ne8;
	Fri, 11 Dec 2026 04:29:54 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796963375; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=WFrnUhjDGygQt8Jim4PbwWkEO/2me39+EBIBRpk7gGpS/Sswn8DgANkZZ9nRkA8OKTpCvrfAeu41yOJzgvQico3HFbc/Cwy0C0Y5omAkolX0ANZJTFI2VPBwDMER1k6vU1RPqO0Gnbny6YoFOhEcyW0EfH0tSchoBrtvSVyDfpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796963375; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; 
	b=MC31jatjFbvnuSG8IQEZkunLzNpod/3z77evX4mLLVCDIQ7AxDt9oe1lOE4tWijdIdvMaoQdDztSZSsh4xGurFyNIA4I7W1nuS3jXo+H6u6W0qMj+EUECDioDMr7zI3wvqUT1efTHCvnThS2SmjzPdGRndshlzEDGOPyCiLAXNI=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=GVazz3fkMm/xHn2Z8duY54hGg1/giAykU4Iw/UrpkVOW6FtquLX4PzON3E8VMD/zKS3nWTeWRkW199bDiLoa3tKMWrrvQepqvS/EPJf1CDHSglNpkh6JL9AT9ae3UTRZZjgOfD6VrSXkGy07s19UrLzo97Y3c25sSctwu7LkeUg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y1bdwSjS+UwacwOiYz7ZdnGhN7m90r5nDLkWy9Eci48=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17969633725641017.2844883964166;
	Fri, 11 Dec 2026 05:29:32 +0100 (CET)
Date: Fri, 11 Dec 2026 06:29:30 +0200
From: Igor Velkov <iav@iav.lv>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints in D0
Message-ID: <20261211-re-sashiko-rockchip-hib-v2@iav.lv>
In-Reply-To: <sashiko-outbox-262559@kernel.org>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv> <sashiko-outbox-262559@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_202952_980955_CDAE9578 
X-CRM114-Status: UNSURE (   4.54  )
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
Cc: Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, Brian Norris <briannorris@chromium.org>, linux-kernel@vger.kernel.org, iav@iav.lv, linux-rockchip@lists.infradead.org, Bjorn Helgaas <bhelgaas@google.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, linux-arm-kernel@lists.infradead.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1 (other rails on restore): restore leaves vpcie12v/3v3/1v8 alone, as
resume always did in v1 and in mainline. Cycling them is what Anand's
diff did on suspend; on Kobol Helios64 that failed 2 of 2 resumes with a
gen1 training timeout, as the JMB585 got power back while PERST# was
still asserted. Not changed here.

2 (unbound endpoint in D0): mainline sends PME_Turn_Off unconditionally
and fails the same way. Making the L2 timeout non-fatal is a separate
change.

3 (chained INTx during restore): right, the restore teardown opens this
window. v3 will disable the parent interrupt before the teardown and
enable it after resume.

