Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D176D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UTbYaqmI;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DzWKHK9y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k3HCyiSgcGAGCrTPX0djXHUkg99O9S/oIWzZcIr0DNc=; b=UTbYaqmInZioae
	/g25TnvBu4ayorN9LrQSOkndW8miZg9dX3sQjyBrHxyFGpN6qsma0D0ecQsJQu0a8hvBBK8thmK4q
	ixUyu/b/bCQJq1sjZvheMVv+rsZU79RgWrKjvLIQDLBEfqvszLK3p7rEJdp253y42PlkoF9dMPWyA
	KH+hNYSPiASRXpVzABMN78cpSNUDrLqlKmsdoAjHUKCcR+F0LliveaTYtYmap4QCrzSWV1pMDU5X2
	iDH1ySrvVh/GQ+Suy57KaQJC4lYB4Z9z9gQUETxcIRSjIjv8A6FcyF/0SgTK2wfFF8/K2dUHYs32U
	ptTIvd8yhf6vS9B5dbjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUhP-0000000HafM-1NWS;
	Sat, 26 Dec 2026 16:32:51 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUhL-0000000Haed-2k0x
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:32:49 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxSnV6gLgzlfpMf;
	Sat, 26 Dec 2026 16:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798302763; x=1800894764; bh=k3HCyiSgcGAGCrTPX0djXHUk
	g99O9S/oIWzZcIr0DNc=; b=DzWKHK9ysCh8yahbyoBRncvSMRbMh+V1XMU5q5zZ
	s5uH487IALMemylMW5RUSzYGHjav2zocY4TkqMarxfleHhKUY99c3ZpZAMAuSiCX
	cGhDwWlmtiNxlOSqM/73Riu9DvlQfuljKfIY061iyPRaMkfVBNuU24ceNRs9vfQf
	PZTKpRuxBL6luTLlLN4i0AYnyXUDXY1vx7Sfrtcn64/UlKcfzUma3EQD0vhoHeRq
	CjvAu7wnTYJAyOfDkWHgbut0PwYWYggDF/MhNUnMZ4sGqe02L738IDLUBGx3cGF8
	QGs5chNAm/VxvHqDLEVodY7WetAI/pEhbQWS7PQ4lQmCwQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id zQmxd_3QbOLI; Sat, 26 Dec 2026 16:32:43 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSnQ5Zjqzlfq9x;
	Sat, 26 Dec 2026 16:32:42 +0000 (UTC)
Message-ID: <13d1e406-d1b0-4e7d-b7f7-697c54434062@acm.org>
Date: Sat, 26 Dec 2026 08:32:41 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>,
 Stanley Jhu <stanleyjhu@google.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Pedro Sousa <pedrom.sousa@synopsys.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083247_845610_C9AB33FC 
X-CRM114-Status: UNSURE (   7.73  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 12:19 AM, Andr=C3=A9 Draszik wrote:
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

For this and the other patches in this series, please check whether=20
authorship information is correct. This patch looks very similar to a
patch I uploaded myself to an Android kernel Gerrit server.

> +static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
> +{
> +	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
> +}

Please remove the superfluous parentheses from the function body.

Thanks,

Bart.

