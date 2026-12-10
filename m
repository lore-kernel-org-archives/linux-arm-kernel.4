Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEEB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0yK2k2P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wso/SCUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VMqH5eBUhfZL8CZJc8lDhhMMkmEgfxNyD3gduAR6u5M=; b=I0yK2k2PLZBBtH
	mtuq+vBYlfgopaeupHGS5azDxWgGeKWkGNppd8J47RFuF6O4VQnL8DNQDAqBvb4ip4V/r09t5F7lV
	ZVDpYXzKgIh2GhZK33O3Vj4o+ucE9pfcHHmrJR6Ge+hDLj6hgtY/2GP3ShRj3KIxEpUr5W9mDrXbV
	fhacYwDpheosm3M9UZUaQ74RLaADginoSCPWm68IJaV3M51YnTb9YQHzhw9GtuukPym+EUW3CcucK
	Y9EMQqSaq1mTG2fSrxKFpHRO5rs0Lo3duIC07ZpcEC00WGaVMal3un+k15IYHi8biIp+2OrWheDu0
	SecYwiN8De+IuwJdvc8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgqz-0000000FvYd-326o;
	Thu, 10 Dec 2026 16:18:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgqy-0000000FvY9-2Su2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:18:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 228D941373;
	Thu, 10 Dec 2026 16:18:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A2F01F0092B;
	Thu, 10 Dec 2026 16:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919524;
	bh=VMqH5eBUhfZL8CZJc8lDhhMMkmEgfxNyD3gduAR6u5M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Wso/SCUAEuZufalGidv4tBITn9xyLIzgo4VsQ3kQq6BEszKB0MUQDU0C3QNhrNtrN
	 GrvQzja2L5O15y2sTLDjXd5PKJtNvcG9RgYCBfwdaztZHwEXOw4/E/0Egl7672H5jG
	 TF3zv1ObJDyoL15UdOeDzY+7TTOdfvtCNuakgCHkqUseYI06IS2+wcO5KWMTzXsK87
	 V9PTq66vcrcieZinplpcgk77M6q2QN9J2qllkoEVxFYV6yHgdY85f2XQbhqHmWYSca
	 KMJDMsFfd/yl6mD39yOU1MUz8saDspZIJstnA9x0PSKYJExOvxIC3wkEWhOnUQL5wR
	 vvlc9lnGre66w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, robh@kernel.org, 
 bhelgaas@google.com, mcoquelin.stm32@gmail.com, 
 alexandre.torgue@foss.st.com, Christian Bruel <christian.bruel@foss.st.com>
Cc: linux-pci@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, fabrice.gasnier@foss.st.com
In-Reply-To: <20261208165142.962459-1-christian.bruel@foss.st.com>
References: <20261208165142.962459-1-christian.bruel@foss.st.com>
Subject: Re: [PATCH] PCI: stm32: Add atu reservation for PME_Turn_Off
Message-Id: <179691951969.831230.7982719379879752172.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:48:39 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 08 Dec 2026 17:51:42 +0100, Christian Bruel wrote:
> dw_pcie_suspend_noirq fails to advertise low power with a
> PME_Turn_Off message because the MSG TLP was not reserved. Thus set
> use_atu_msg to use the generic dw_pcie_host_request_msg_tlp_res().

Applied, thanks!

[1/1] PCI: stm32: Add atu reservation for PME_Turn_Off
      commit: 55784b350e5af19bd55c3b426947bb4460e26f10

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



