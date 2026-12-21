Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03751606A600
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wac4TgC5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=ct7x/Ze7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=; b=Wac4TgC5Nddfpa
	jMpcXnZcb0+lYGUR/X5TJeYx7ajCZeUBUTS93BikYxwUbN+MOo4nWWnkzmNBwBksdWkL4CGgc4v5E
	pk8GoTxSGxajcgrKxjl23d4HPFyuNWDis1+PALzeb1Aq4ssFQm5cvh2p+Wi0UPSsghe5HbbansL8M
	f0S8zDyBldE0kJ8w+ODytkB2br7E0QzApFv/1NsKfyxg0YqoJqtNXpgAFr5IGqanTCOIwdH3LoLP5
	d6eLwYa8p36wepIR/UxHkICgAnkm9H32uE0QanEjfEp3NG712wFEQM8gYSHCdz190+Jx6xsP9IK/U
	EuJA6KiiVXxD6oEfjDpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfimT-000000094mE-1RaN;
	Mon, 21 Dec 2026 19:10:45 +0000
Received: from sender-op-o11.zoho.eu ([136.143.169.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfimP-000000094ld-09TW;
	Mon, 21 Dec 2026 19:10:43 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797880232; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=gJA/RkJYpUf0VfguP4XXBgHKOLkDCpj1pNIs9sjs0USRLfHAF9EPf06pYb2CqKuArcvELVvjsEYumzAowET6WEiS2vyrh+YMBQ9wV66rmqEN4JzraQqxBAvKJf9aN9l8E4sMb5JtRvF3PxMUI3conbbfaAPW6CcwTHwAznGtMWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797880232; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=; 
	b=Ve/1Mta2HJFcRC+tjKrx2iU0revGZWE+Mp6d7ZU3dN/bmOeZI43L+VCdjIcv9WsiyO1XvExiG+JIMWJ5IA46gXho6ecaosVYCOIslptpyjW+ML3e6D1GHGVMf6dAff8YtxRcGrxcN//EkZCJCTNiopll8JkOE3G4LK9z+088JWE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=ct7x/Ze7dvopnELR1CTaNvPECS5OV9t9ct9xuZl4csJcse7XMc+eaacs3EsIA9Dj0nb1oyxvzIbCQWdmwYC4M0GzsrAKXOAHQ+jIBnz7Z9FM7SRLRm7gJ4hxWkr1rPuDEI7J8tN1L0SdwOd6Adhd8lp2K+otBjHHD7MQKKF9vLc=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=UlvMxf4pR4FGQgJq5FHeilPjojYV8M9uofrcQW6SX4s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797880230393190.34676116913874;
	Mon, 21 Dec 2026 20:10:30 +0100 (CET)
Date: Mon, 21 Dec 2026 21:10:28 +0200
From: Igor Velkov <iav@iav.lv>
To: Lucas Tanure <tanure@linux.com>
Cc: Igor Velkov <iav@iav.lv>, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Message-ID: <20261221-210425-re-10be943b@iav.lv>
In-Reply-To: <20261221182105.634263-1-tanure@linux.com>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv> <20261221182105.634263-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_111041_242416_8746B356 
X-CRM114-Status: UNSURE (   8.26  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 18:21 +0000, Lucas Tanure wrote:
> Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
> These numbers are from one board and one drive, so I would not use a fixed
> 2 ms. I can test v4 here.

Yes, v4 will hold it until L2 idle, for at most the 10 ms that
dw_pcie_suspend_noirq() already allows. Patch 2 changes again, so I
will carry your Tested-by on patch 1 only; a test of v4 would help.

Thanks for the hold-time numbers.

Igor

