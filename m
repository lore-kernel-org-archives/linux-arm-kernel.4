Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 10:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aBtw64bp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDOPHpKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:From:Date:Reply-To:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qvewcnjVPFi/3oTJf7wr756A2MCK0Nl/oik4pRtA+Mk=; b=aBtw64bpetziQSklBsGI2bIWjA
	okpTNPa6SE5L5ADdGn+YRdDp7uB4GSrd9KxG3duuvfus4y1GWzBewGWsUblvvy/CY5Gfwcc42WmYz
	rqc9vZW5LF820hu3lSpqsqRP1/2vlHjfmo7BBBxbn0+BWFaixQN/MpnoYjQLp7MloqGkKRUerVD7g
	FQsFnRC36kltH/rJz77vhYh2RtrfcBHq1VjyzVti+OVXOpzrZXMuRYsaTBQ45JrwheZ5bxp4+aDj2
	Z4JP3s4ulltsanXO+n6ysa8pZkf5EFKTEC8sem7umhkvSqVC0MjE7W6TtTld7ADvf5NcKFiDoZJ55
	TJ4ECDSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVup-00000005Exu-40aN;
	Mon, 07 Dec 2026 10:25:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVuo-00000005ExW-2jdC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 10:25:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1CB461F20;
	Mon,  7 Dec 2026 10:25:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907BF1F00A07;
	Mon,  7 Dec 2026 10:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639149;
	bh=qvewcnjVPFi/3oTJf7wr756A2MCK0Nl/oik4pRtA+Mk=;
	h=Date:From:Cc:Subject:References:In-Reply-To;
	b=UDOPHpKG4jOX2OeRwTFnQLrQuwFQPHpwsQvgEuqYJMHeKF5jqWGG9LUdhlrnlZqGB
	 HCwEk4kZtLlsspMsfQ+NM/fei6Zq9tIE+SePfnVF4lAds5b3DA4RV459ktjYhssgcY
	 6A04wxlzlWM0JL1pseMBUnKCQch354KhQQxDEzWKmJ3pRG4N4tNMtzQB72BAwPsOPK
	 26LiKpIcrgE3+jPV/0jzqW70o/pqakuTxBC9Od0H+aJC46NX6WeZUEBo0TLPeyNmp2
	 og35t5asX45XXFaEfRFVLUPx5KzCH1Iy3LX7gXwpKDoSCEv+OniKQDS7saJfw+9Fi4
	 np2ha2bZwS6bg==
Date: Mon, 7 Dec 2026 10:25:46 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Philip Radford <philip.radford@arm.com>, linux-kernel@vger.kernel.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-arm-kernel@lists.infradead.org, arm-scmi@vger.kernel.org,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <20261207-paper-dingo-of-atheism-c7cae0@sudeepholla>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <axYOKgGmYmx9D2wv@shlinux89>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYOKgGmYmx9D2wv@shlinux89>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MISSING_HEADERS,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:38:50AM +0800, Peng Fan wrote:
> On Wed, Dec 02, 2026 at 08:36:34AM +0000, Philip Radford wrote:
> >Hi,
> >
> >This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
> >were at risk of being overwritten with an ERR_PTR value if a subsequent
> >zone failed during scmi_powercap_probe() in a multi-instance system.
> >
> >This patch stores the pointer in each registered zone to avoid this issue.
> >
> >Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
> >setup.
> 
> scmi_pm_domain.c and clk-scmi.c also use global pointer.
> 
> Do you plan to address them?
> 

I have one for scmi-reset and scmi_pm_domain locally but not yet clk-scmi.
Thanks for pointing it out. I wanted to audit all the drivers before posting
those fixes out, will do in next few weeks.

-- 
Regards,
Sudeep

