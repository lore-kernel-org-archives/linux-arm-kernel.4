Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F9E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 15:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Y212vvR;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NQLVYelY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zwzDf5s71hcuJLdtYmY9dSMEa28J/8RDQN/dqvf4Pu8=; b=2Y212vvRksdOpG
	fm6vRDdywkGg11Pblom0ADex4s7c+2Q59y4ktH0k7OywZOdlxC/WlqoRXUBsDiV5V9fyTf7MGNWdh
	ekiB0p+Dj2cofsuZit7h6qeOSh862iBjAAl9TtSP71EmwpiSwEGgQ0oe0PdfE3PI7fhFEAp8BeXZO
	dVc6e9Cs+HL7D7q8zdmtM0KIEnTnldw34ZOrje/f2he2WWjAqHzpdM4O54tACPWqJsJth3mxz94y9
	v+kk3JBqxiaSd/LLlQ+6dPo1crnmySyjNUTWLy798lp4KtaWqRTMGAJF3MqXmLJCK/BMAqnrkKItN
	obS3V8p4jyBnetkqS38Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTqi-0000000HYOZ-1KJ6;
	Sat, 26 Dec 2026 15:38:24 +0000
Received: from 013.lax.mailroute.net ([199.89.1.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhTqd-0000000HYOG-0QQg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 15:38:22 +0000
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jxRZc5bFzzlfqB2;
	Sat, 26 Dec 2026 15:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798299493; x=1800891494; bh=zwzDf5s71hcuJLdtYmY9dSME
	a28J/8RDQN/dqvf4Pu8=; b=NQLVYelYOfMaGnx78awZ5qJlSI67+FUONK58YDlU
	/svCIiaKoOm9twIhu7Knc2fRbHhpFZ/2avzQkj5BpbaeNVCEL/CUmPJXdjxI/DpZ
	/vcclBMNHlslGaSSCUxaQW/8UBjg+SZ8glFy7ju4suWR1nZjnIejfB4qhcA+8+dJ
	hyGrdNo6uglGKL8ds9GW0IM28yTFwyNoX+V//xdKSh0H2dNOYDllLsL3fZkebdie
	MrNlaEvNoLL/T65z6OdhGomxXLJb5OocAzgXtGpsj5BI/Yf7oK7obDvBgYwmxFBC
	3oEC8XgoNn2Acz1cKvIwY3HbPA2kC2P93aANFtjCZzi+jQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id QBmzNILFqydj; Sat, 26 Dec 2026 15:38:13 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jxRZY0pD2zlfq9x;
	Sat, 26 Dec 2026 15:38:13 +0000 (UTC)
Message-ID: <d8ecd53a-c930-49ec-aaf7-86f2662b7a8d@acm.org>
Date: Sat, 26 Dec 2026 07:38:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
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
 <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_073819_288017_780A0468 
X-CRM114-Status: UNSURE (   4.91  )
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
> ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS whe=
n
> UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
> enabled on the legacy UFSHCI interrupt line.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

