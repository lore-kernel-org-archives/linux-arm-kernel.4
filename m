Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FA9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1+HE/dmo;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t6QhQGvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4cYM8on1CX/Dtw/FJpizcREA/G26KAkBtXxqX/cOZNw=; b=1+HE/dmoOXlCAd
	47OoBD5YbG7mOUu57oThLBi2ptoW43gKO9GSDfhw78qnFrIqElvKxFMgwq3OEy9WAG7sbAKNbgVR+
	+txd3uWg9TM32MDpkZYZhHbU3P1BIq88yISuhaF1WhRUiENE9wvpPNWdbB5iPt22oeE3K0ky4cmFc
	nGY8Yay9MVCm6ppIBGtfuY3R0ycKVGYRjifo1Na5DvK0pHDS0p3UEl18b78h53SphFSF9ZfNhB7ds
	HNOSkEJDzPZK+U0S1hMj5HbBNVT/NRFFqtOV/21HrMcjG1tFwxy4wIYzTZOXstkcwvq4S2JHJULec
	durZhKLjyA62EXB+MMJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3aY-0000000E5yy-1DdE;
	Thu, 03 Dec 2026 09:58:54 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Zx-0000000E5bs-2zNi
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:58:30 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B8C611516;
	Thu,  3 Dec 2026 01:58:03 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D86473F7D8;
	Thu,  3 Dec 2026 01:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291886; bh=YQriKkkJ59zAp/uU3aiZMcYhmijaiPcJMWUK7BxFYnQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=t6QhQGvR9mq+hNgXGAqa4+tb7SSsqmZWfcq/Cze/7VN1TslRav0sng9wcec1KiAxo
	 ZGdVZ5luElS5tGtln8vNuBsgRYDYFoF5J2G/C0JwM1qIqoQpOPWsDZ5TigNAZ31eIN
	 1WQq3P33v940AOFefhmxyaP1O+Sh+p3g1zk+dkiE=
Message-ID: <f057293f-e515-4b2c-b308-d92f9f01b847@arm.com>
Date: Thu, 3 Dec 2026 09:58:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 43/44] irqchip/gic-v5: Rename gicv5_hwirq_init() to
 gicv5_hwirq_set_priority()
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 lpieralisi@kernel.org, ruanjinjie@huawei.com, liaochang1@huawei.com,
 ashok.raj@oss.qualcomm.com, maz@kernel.org, kas@kernel.org
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-44-vladimir.murzin@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130155506.118408-44-vladimir.murzin@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_015817_939655_4EC35F96 
X-CRM114-Status: UNSURE (   6.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 15:55, Vladimir Murzin wrote:
> Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
> IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
> priority. Rename it to reflect its actual functionality.
> 
> Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
> ---
>  drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------

FYI, sent as independent patch [1]

[1] https://lore.kernel.org/linux-arm-kernel/20261203095338.111945-1-vladimir.murzin@arm.com/

Cheers
Vladimir

