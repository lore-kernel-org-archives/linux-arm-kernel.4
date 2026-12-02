Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947E5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TR3tOGt/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Fgj4cwlf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=; b=TR3tOGt/UtfJ3/
	8PTy+Bxr8+d2qfBvf7L+015ZfGLoc81RlIdkoGMBOSwPBqGGDYMbOQ5gp6zG+nKtd/RPbMKZJnusP
	qhLKt13WEhn+AlcnaXXyevQZyANzdSveqq55qcHqTBIcKKUbMePevXODW9BK9irTNuvMRHDLYhyiD
	/4VMnx/gqdb5F8c40QnngoBgjoekJJzfyRa6RVJ+EY7vKKIeWTGGUN5SwhAGjZ5X4Jtkw8bNBuNk7
	dG3LMyM1j0P3DfIXB6+7rHMo9IWxCcICFk//+LYBPVy4SDtqN5H3f6jVeWG7ulSO3aOzj9QfYz3pg
	CMCRhQkEarccAJ363nZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaHk-0000000A0L6-2Q4l;
	Wed, 02 Dec 2026 02:41:32 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaHi-0000000A0I9-06g9;
	Wed, 02 Dec 2026 02:41:31 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796179279; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BXbhA03bnoDsqvisBZ02MR3p+Zf+EhjMG7WxV4RtKBbnBCg+YhKLqUwEKPC4kyv0xTbLBvSMfNOVrEMdy0c61PmDEh3Okhlh0MgSnhBhqJ4EWFVlkqnmeA5El4LbuokNOPFAFcgI1hFNpA4vLaDlIbIYqcInSbrHesYKQeLiRlI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796179279; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=; 
	b=CmimQ2i9uGow3N3UZzSTY66L9tWmNWeoBKJH0gJ7pOtbAjY1YP2AH0rHuNozWt3gThPtNWCb9fZn6eHlqcn7m+67pPSA6huDX+NG00J3gAq1n9IampX1O7+dq/CtkbfCxnIwwuI5gsAvqXQCpGCIQyjOX9MM8zQmXk9qS6GTO4Y=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Fgj4cwlftV9rguQBX6AoN0LnnIm/pW6h2zH+0X37ypbtEu4XYswS08piv35jnE7terJifNwKQrOJnrE80Kyfa5lER2I2rwy/wl95gh6Iambsd6FJfHUNgJKGYCiDykwIe17OKUMtHBBrS29sygG0VJOBrbZJLQq8YRmVsyAmYjk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=5+4jmSXkzMt0Hbvz6cNfAEAO3tyvtUrby5FcGqxcsNw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796179275929630.7409164126041;
	Wed, 2 Dec 2026 03:41:15 +0100 (CET)
Date: Wed, 02 Dec 2026 04:41:14 +0200
From: Igor Velkov <iav@iav.lv>
To: Anand Moon <linux.amoon@gmail.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Manivannan Sadhasivam <mani@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, iav@iav.lv
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints in D0
Message-ID: <20261202-re-anand-rockchip-rails-test@iav.lv>
In-Reply-To: <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv> <CANAwSgRaHubdh8o5Zd3k5Sa_jf5fWuEuCXqbQu7gGL71MwC+8g@mail.gmail.com> <20261119-re-anand-rockchip-hib-rails@iav.lv> <CANAwSgSs75e6ACaP-bw_JGJ1=VrMGmvduDCx6HMhXSmLsOJddg@mail.gmail.com> <CANAwSgQ71TH6Y5oxsT4ztbFsZeUZ9Rt3PKSHNjcttwWdEnmCTw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184130_339868_C3309438 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026, Anand Moon wrote:
> Could you give this patch a try? My RK3399 dev board is currently broken,
> so I can't test it myself.

Hi Anand,

Tested on v7.4-rc3 (your base), with ep_gpio renamed to perst_gpio.

Helios64, where vpcie3v3 is switchable: s2idle fails 2 of 2 with the
diff ("PCIe link training gen1 timeout!", resume_noirq returns -110),
8 of 9 without it. The JMB585 gets power back while PERST# is still
asserted and the link does not train. The one failure without the diff
is a config read abort after resume, which plain rc3 also shows.

ROCK Pi 4A: vcc3v3_pcie and vcc_0v9 are regulator-always-on, so the
diff does not cut them; 10 of 11 with it, 11 of 12 without.

The enable counts look balanced already: suspend and resume toggle
only vpcie0v9. Which failure does the change fix?

--
Igor Velkov <iav@iav.lv>

