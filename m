Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6A0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ptHGdOtS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su2Ss+pm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QkOZ43CGSikukUE40axQ5uABGw0ktyQG9B8sENm89/8=; b=ptHGdOtSNYiL3h
	QBWhkT6EMx2nUMKQSs2nnw9O6b4jcNHN36G1CRXWCQaw5T665RMYPCOrulZSX5ICdwQq00YWBgsRi
	/YXcFxLvGhpSPZ6Ydw/bCJk4UDLkqkCR08FrZZjYjSii8CiIRKqUgEDSX0Wwlyz1exrUu7j1SzIwv
	9DDCY3A0IMsUMAiA1HNo3/8eIWOr+UgTda5xieI6/GYjLuYbcOKE8abKO9NwWYFRkdnW1N1pkF+0u
	7HD2txmifEHQvwtgyvT5qBMDchhKjYry3FK+0AaD9L9o/eScPwuBAVB7oI172KNzITrB6j0kQXR19
	aiN+wGNvJwgwOSye6wJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfImY-00000006RV9-2pip;
	Sun, 20 Dec 2026 15:25:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfImX-00000006RUH-06RS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:25:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70B344063B;
	Sun, 20 Dec 2026 15:25:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3581F000DB;
	Sun, 20 Dec 2026 15:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780303;
	bh=QkOZ43CGSikukUE40axQ5uABGw0ktyQG9B8sENm89/8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Su2Ss+pmPXVd8sC5N7CStebHSV2BdQBcmrlCFFGUaaUleYT114U0NsxNsTPEAUmbr
	 AfsiLTntsjvnV7k8IkZHeqdsEq6C6Py1UG15jFZVoT+EohIlMQIMBJ+fdVTANLZhFv
	 jFnEjO17DPLVYdOA2aeWhO5OJJFSEVmRw1sc7Z6cPnsFZDJZB0BI08HXDk4wEHUuxd
	 4ePZQGQpjvrV5IcZhRgdjqFeM8pALe9k0sJpVU2QfNc6xqM3g90qupy5nRh0uDjh7U
	 uczIrWRFAtazydMFjGMNlEk7Xv2VJmfbWdQV7LQ6wQ763OUi7B4+/if0jEROpdh2VC
	 1neTZXw19LJGA==
Date: Sun, 20 Dec 2026 07:25:01 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "Jitendra Vegiraju" <jitendra.vegiraju@broadcom.com>
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 richardcochran@gmail.com, linux@armlinux.org.uk, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, linux-kernel@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 bcm-kernel-feedback-list@broadcom.com, bpf@vger.kernel.org,
 horms@kernel.org, florian.fainelli@broadcom.com, quic_abchauha@quicinc.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com
Subject: Re: [PATCH net-next v10 4/4] net: stmmac: Add BCM8958x driver to
 build system
Message-ID: <20261220072501.2933696a@kernel.org>
In-Reply-To: <20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
References: <20261218015600.162555-1-jitendra.vegiraju@broadcom.com>
	<20261218015600.162555-5-jitendra.vegiraju@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:56:00 -0800 Jitendra Vegiraju wrote:
> +config DWMAC_BRCM

We are wrapping up the 7.5 release, I'd prefer not to add new kconfig
symbols this late. Please repost in the second week of Jan (once
net-next reopens)
-- 
pw-bot: defer

