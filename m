Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F04A606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 16:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vfFOOUAQ;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b8STuJt0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AoJ5R+ViHaCfIek6t49JKtZFMV2Uy94efBL6aLY/csI=; b=vfFOOUAQATwVFm
	xvtZ2ugDrDQuaJvu1Kr8rrW/qLjggZiA5rIaJ97sn5TsGqfQbq0WM6Qo2RuZn9IYvVmaHko5uj5qQ
	WsxbaBB96cvW+YGx23QEjzwFkIBkfAlla3uS5PZKn6UI7Paq1rf06Kzj5ZDTvOPC8SC2NTjJ2784e
	5eQELnNB94beIO8P2tTW7I6QeZvAAltJnBoqpfqS2/qY3DlLPdQWdCycjxY/an+cgGI9PnmzZP1K9
	D7hLFgo96QYJPMYude4WlQBatCmm5kQvTWM0YBwRfjlnQulPE59ON4D0DRfCzhzY/VVIKjH9ZjWbm
	p1F3T1IubBgmzbVBYJ0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUTG-0000000HZWX-2gQJ;
	Sat, 26 Dec 2026 16:18:14 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUTC-0000000HZWD-0qhF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:18:13 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jxSSd1YDKz1XM30r;
	Sat, 26 Dec 2026 16:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798301885; x=1800893886; bh=AoJ5R+ViHaCfIek6t49JKtZF
	MV2Uy94efBL6aLY/csI=; b=b8STuJt0rj2WsoetmzIkBHkc1p9UCM9DPhWduwwQ
	glP6F2+ao+Murw8ASlN7wqtKIVuwEzNETRh8G0RxOtT5NLogfe1MkPtL3wME/br9
	p75PQafF+85SSPzh/niWAkHWP7zUW3DXCKN3cevZ+870umwkjz0rWFoKcl/B/b4A
	c6xRwOOb2kIF8jHfy7Kgkc9IehijaPRIX4OKlBQ3V1jQeIyS3V/r8FraKFhWFN3M
	6QrK0DMkrI3IWfXLhkwsKtYutp2KZisGkn7uK7JbtGRKVRoa357c5nh3a2HAchHR
	Ty6eUzudBaVhe8p/RU5sc2vjmFz5RDbDaue1lDpP0TLUBQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id kQHrCSORA3Ku; Sat, 26 Dec 2026 16:18:05 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jxSSY07hXz1XM30n;
	Sat, 26 Dec 2026 16:18:04 +0000 (UTC)
Message-ID: <2fc2e06b-c4c1-42ac-ac11-38f07bbe60b2@acm.org>
Date: Sat, 26 Dec 2026 08:18:03 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
 <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_081811_226597_F7F3794A 
X-CRM114-Status: UNSURE (   5.41  )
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
> ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
> private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
> CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
> modular host drivers that wire per-queue interrupt aggregation groups
> to duplicate those definitions and MMIO helpers.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

