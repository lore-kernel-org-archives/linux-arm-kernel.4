Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6243E606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 02:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u0ki/Or6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dhQav7US
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=; b=u0ki/Or6tJeV6Y
	+FEwTr9PG6dZGmRj9VncWyhNkE8Rn/vfprmIpcxcjKOdaRc33HJdP2T8JjFGjJNkB77B2tYT2qnwk
	rzowUjqJ/cQFtIkMRdAgHu/QeMy76gl0FzZFlvXfeIt1b2LMlgcWVxJdlGmAEYBv4JlbpnxoVgCEx
	Re/QwfmYh5DZSQLMRzk9d5XtvxMFA+aM9zW24M3T44hhlSwwx27QVK9ago+8cb2fzf5hpJEyYkqH0
	8mvWnsKucdq3W2hUyCOb0AjluvoxWQlYjf6mY0WPhD7co2rMcvR/m9qyczwTN2A6bwlx7DZ/2KGHc
	P3IHfQIH7MuboIVC8Q0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZl-00000006JYG-35bK;
	Tue, 01 Dec 2026 02:26:37 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDZY-00000006JUE-2b15;
	Tue, 01 Dec 2026 02:26:26 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796091978; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=PFzVzEHDflOfGqPZadOeCAQdl9FM1VFsLZsC2EiqD7QCy5AAM7v9kTTOuUeZtKLg+9TQ4odfTiK19SA8t69xpmzwc3G5dsiZPwRrJKIVGPYLaxxW6XECekRnSUCG/XDOSCdTwb8oTWZaixnZk0VtBoFXPU6dPHzkPw8UmpK4wbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091978; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=; 
	b=Uk96LWv0VmAOiWsq5OsulQp/PTtB7umpU2sZ8eF5rswZW9I/TowpVd2uCTs0Dn5A16Ul4vkFtaFIs3XNkdLZy6AqHAMEuUI86VN2kQB9KWtZaqy2Dtl7t5W4TROv+TVN0g+U2QQuoU6kbJdwuZT70+o37Ew/IZl61c0IBb8d+Wg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=dhQav7USPHmtum38HgN08cGyzUKJNoFHNCGmpl7Dc4c09fGEri6GlINv5n0/ngkwHqckIHE1fWZ2iotSqbGJe6LfBJeHnbiTFdLZ8cgRafJ60anPCb4s4Y0OCWEJGDnOdugAcqdPn71Gpt0AkDCVG/fORnB5KdRBmg9crRCWFvs=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796091977697495.742800409889;
	Tue, 1 Dec 2026 03:26:17 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:16 +0000
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
Message-ID: <20261201-ping-m1-sdr104-1@iav.lv>
In-Reply-To: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
References: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182624_927613_6037E160 
X-CRM114-Status: UNSURE (   4.33  )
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

Hi Heiko,

Gentle ping. v2 keeps sd-uhs-sdr50 and adds sd-uhs-sdr104, as you
suggested on v1.

Thanks,
Igor

