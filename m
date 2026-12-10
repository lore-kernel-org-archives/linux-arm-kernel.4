Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10C7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OtOUNXR5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=BOP+XHyB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=; b=OtOUNXR5s1oNJK
	Tajt2ziSLlsdQHF5CRXvX+1yGi24Qt85N66DTQXgv9rINjCCVP/NKvBs2vZseL0I++ItiGvraDLy4
	OghTdPCjzMmNg2wWphbYbdQvP2jXmnMhQBWd2YctQA0V/Q1OIIUViGPV8ws/mHEZIeCZTjmTEoBk6
	Eg+hZKV1kRbscsKzZrj8JD7ad8P7ZoTl6PsRWyRpKi7+gGkdiNE6+13ujIV5lGvDfq908rUCDCshy
	PNKngmNHpNhyAhL+eF75ry3c3imfsqPJx8kWNjeCPYMm6EV0AZXITyvnGpIg9Auz0myex5QIBnom5
	Qqzks448gL2Pc4GZ0DMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRx2-0000000DWom-3cwq;
	Thu, 10 Dec 2026 00:24:00 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRwz-0000000DWnz-49s9;
	Thu, 10 Dec 2026 00:23:59 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796862228; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=SpRUCAqcGlPRx4dJMAdnOZ71Wo9H+uCY+pU/DmwfP1rGym703+nv0PimaJ/emGbo9Hd1AwLFzArV1af/ajrS4qLh+wZekfcdO29X06qprvnz89vNkD4q2o/sv8CguCia2znVV8ZAeek7yl1fbAFQf5xNnzJL3TodWk4Bc5EGQag=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796862228; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=; 
	b=Kdx9t4S4j4j9acwqrvvvqEFUIrswmKuKoLIQCYbWrDdpjdRYOg/hkxhZ8yYUe0Fa6TcPuWPzfrG1vQhwwShfq4vkoawC1cgobDZOvxpjnXAfC6hEGYHYOl3GPXPEwgDu9o7E2sCCBoJav9Ml+hOSQQE8qJhSu2godmNPSCyl4gQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=BOP+XHyBxU6kab+PWfOPsbDUvvpcx+cqmvXCQP+mwrcJ2cUak8xDKxldWG7Q0FqPBG0oXcEd7xyN915QRTycemvHfVjpCZetBMtHz2iFYRVAkP4CiC+A716RW6SrmwaoMhY98BUUr8FfsrJnjCKruS0DfMZC28eH6P+fadpPnnc=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=G8pcMt1AKBZacAK2ppfdDiA4a/+H6iwCMfj861DumTM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796862225641864.8776258160626;
	Thu, 10 Dec 2026 01:23:45 +0100 (CET)
Date: Thu, 10 Dec 2026 02:23:41 +0200
From: Igor Velkov <iav@iav.lv>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH 2/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261210-re-mani-meson-pd-1@iav.lv>
In-Reply-To: <179682183969.82809.15287481215543039766.b4-reply@b4>
References: <20261114-b4-pci-meson-suspend-v1-0-be3d04a13304@iav.lv>
 <20261114-b4-pci-meson-suspend-v1-2-be3d04a13304@iav.lv>
 <179682183969.82809.15287481215543039766.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_162358_328156_82042ACE 
X-CRM114-Status: UNSURE (   9.68  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 18:40:39 +0530, Manivannan Sadhasivam wrote:
> This dance is not needed with this patch:
> https://lore.kernel.org/linux-pci/20261209130743.619645-1-manivannan.sadhasivam@oss.qualcomm.com/

Agreed, v2 drops the flag and goes on top of your patch.

> Why does the driver need to care if the power-domain is present or not? It can
> invoke suspend/resume without it too.

It can, but I can only test SM1 (ODROID-HC4). The other boards with PCIe
enabled are all G12B (Khadas VIM3, Banana Pi M2S/CM4, MNT Reform 2); I have
none of them, and without the check they would enter L2 and power the PHY
off in suspend untested. A device allowed to wake the system from D3cold
would then be left without a wake path: the meson binding has no WAKE#
line. If someone with such a board can test it, I'll drop the check;
otherwise I'd keep the change to what I can run.

