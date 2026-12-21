Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418B4606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IboNPvns;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=RtUNzdze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=; b=IboNPvnsYUnO1q
	837QAmYXB2hDLX27lHNDkGTshV1+wsjn9mn1ku83KIpMTg9/Qfce8eVxlqsULDsu0fJ4ThTNbqu0v
	DywQbRKJ0ONnq73imYBUGS+Sv/Bblno0qZJWOkawy+0b9kR5v80UcpkmzaSRlbMyM6RRQd4Dkeslm
	VyRBjzVB1x5SpLEzSjzyHtrKdxPGfMFXIC0JRbL5rroPdd/sLhIJL8Hg4uZ/PltQMcy8rHHgqZBfE
	NdGCj4mZy/bORIWNGbuZ04wbZu3A3FRs9AqDPd022BUXjBqRUYR/mh+bGyu7FPzFO4czDWYQV9Dry
	6gHH+UjVMg6wSfid5v3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVy1-00000007CzU-41Rh;
	Mon, 21 Dec 2026 05:29:49 +0000
Received: from sender-op-o11.zoho.eu ([136.143.169.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVxw-00000007CyK-49Vu;
	Mon, 21 Dec 2026 05:29:48 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797830974; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=YuJYJjg//KMvh48HDb8evseGxv7q5/bhGzvP3GLw7FeoxFfs07+8dRKJlWhjXXYNblbepTatkeYGmDAIY6lxNd3dS3jAq56KrPIxri5ye3OF3eqS7YtLHr7EDM9DLPrabY5R1fB+WFodMEAuRYtTnNX3k+YTo65XsClqTFqSSm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797830974; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=; 
	b=PgtfbnWFhNtE6T+LPCMHN1+SOLSLsYMf3Nk2MrbMNpUWirjHRhjBvw9xalLfGkil4F8LyNb/JaXZrgEGSz38kkguHHgCezfo8mD2teRsyTERQXnbJsR1T+dqXM2UbAxQFRP5eQL3p3iTp0JG6Ndlu2td1to4cHRcS2Sedc0/Hxs=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=RtUNzdzevkCOkw8XIe4bPTnEWoYlH4no5Kxap38fzvONGXSzOZ92rrUcY4z28LYh10Dzc6U531pk3RpIojXmxCEABeYi4/wGwzY5laurlXAU/iAPmjr7cj5LQCph4i0HbZYpnDGUd9vLt6VWW9jZOhJPb0Rk8q5DWHdKlA+akJI=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=T/ltkHiCiKtOFg/zcoAI/C2TBQWT+NMG4FXMgFkPc68=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797830972818341.0768431786789;
	Mon, 21 Dec 2026 06:29:32 +0100 (CET)
Date: Mon, 21 Dec 2026 07:29:30 +0200
From: Igor Velkov <iav@iav.lv>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s exit latency
Message-ID: <20261221-072422-re-30f4aad6@iav.lv>
In-Reply-To: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv> <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_212945_310283_7696FA6D 
X-CRM114-Status: UNSURE (   8.57  )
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

On Mon, Dec 21, 2026 at 09:15 +0530, Krishna Chaitanya Chundru wrote:
> > Set 255, the maximum, as pcie-dw-rockchip does.
> I would suggest to use devicetree[1] to pass this information for the platform
> you are using seeing the issue instead of hard cording in the driver.

A devicetree property suits a value that differs between boards. This
one does not need to: the only cost of 255 is a longer L0s exit, the
patch reports it, and the ASPM core keeps L0s off where it is too long.
Do you know of a board that needs a different N_FTS?

