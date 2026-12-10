Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B43606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bw2XQbBe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qTP6NZ/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=; b=Bw2XQbBe7sysyG
	DYP0DlgfhjrmMsWlaNa4cRmsLQNr/Wr2A8JGR1AQEU7dRdFo++uz4Nuok6vFyhEFrxPb504PRd7Ak
	D0hXkTDJP1vPBYlnSuJ4xz33jOKVMzvmC0RxjVByN5WzxuXQ30SWWE+EiYhIt6QbhLAyf+v+peE5E
	9z5mgSXw4GckOaGhMR6cuvXPeq9TKHZ84Df41gZMUQLwhADzQdFkC10a5QSi6kOjY6oXqCVTvn02d
	udhzAcqlq+w9VyKOW7mx7SSWhcsHg8hHc1rh9m9J+w8/TP9fj+OWjHqythd+sOP9DkQrX0L8L7C8T
	GChc+EXDc3gKJ3eOA7BA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXQv-0000000Dx6E-1ff8;
	Thu, 10 Dec 2026 06:15:13 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXQt-0000000Dx5o-0T8P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:15:12 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8e647b688a3so356126b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883310; x=1797488110; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=qTP6NZ/22A6F+RSHBHn2KFLPr664iKRpbSJ49q8nmspvZ8UvNuWugOnhbc0d/163rT
         m4xmWy4BLtFsuMb3+vT07ywq/MnAh/5DfhW9b2TJ/NrkAGSnq7LdPcOVx/T8uHQ2Ysc1
         ZCZbaR/cnnp13zSn6M5GcyseTd1dmA/zTExUBlRQRyn4VfkGk9BkXOTWXQb7PVyu5vSb
         Y0r9zOj4rGfBIZLnErX0YhMFja1Pg8snTjR5CNDwaqv+Qwcx88EoFOEdICY+r/fw1wYh
         4JUs6htNH1DJt0NLVwBuoqg/moRKTx66zUwhAvqj2WLgPMD7FnBVagyeEpqTkP9RYRV3
         1Vkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883310; x=1797488110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=vgNfcSku+6nvPqLKccOoYmXS/G6BNjPqJgNfCfpJgjMZn7ZHUsXxnM9frj1IZU1WUU
         JYW6IDI8MytuMvPU7a3LLFpszYC9pI6EzQvyDcC0ttGAnW8HIfRapO3z63/SSoYVPovA
         sdjXqSc695v7zvjxsUMA5Y4xU345yMc0XGGWbHNn1n5OMyyjxQ8cqR6a7sdDSU237exb
         Pj9YiME9GKPVAxFWdxWprCwlf7XVwPxvKI4KFRNau+RCill9iyLQX4f6gYm+eUPpuDPG
         /bk0V5rlpBh7G0Y2hA3sPXP+Jv54URyoG1vwrcboGamenHiyW6FPRaovFHvalnAasApC
         WC2Q==
X-Forwarded-Encrypted: i=1; AL+hErFLJec4FIaqJXV3/H/s+ei80qgVRTsqAKqgRk3/M8fEsnmY2lnkanT3p5ZItjZjtjAD0hPwys/qa6PJZpGTnlOu@lists.infradead.org
X-Gm-Message-State: AB4q+uHgy35sFEu2sQ3N0iOzp9j+MUF/SaTFgMu3FkX/mF3EoBpvK73g
	T8QjfrJzyHU65Axvv0ryIbUC/BzDdd/XmrCLFj5oQttNHaub3DW7B5qd
X-Gm-Gg: AZFdTZf6443HHUXQneZ096OJtkM6AqljyMhhz9x6JP4yGltnQ+3Omj2eGfqtuC/Wk3o
	t9scNEDRoFSbeIdNjucR3HPZhQiqc+TxiZLywq09ZNaguA4d8srrPwx1/cbRNpwOnawOkqB1AZc
	nlGPZ5Ef/gzW6mrnjGZ7YUs8m69vgDisMcqr3bKWGYvBOuPVO+iwuVWxqLQZ23DwEdbBx9aqTL7
	fYgEO45eLA9DVw5pmoe2CK7p7Eu2CptJIQI9+H/bEYRv+kho/UxvzsGHLi4mafuFFXd7Q8ZeVv/
	ZTiY8LdaG6Zvpf+X0PWzC56sjo2HUfgUKx5cIRuWaZFKuRNeDJK0sZpbVJBAyiCaQGXNwI5ALFQ
	m71T/ohY1Tr0ntMvH04AdbV7OLgf6+uW2cN79XfeXiRZWTqRdi/f0ar6tJXiaANbDpfXhnPlQrg
	qTtJbzD6CLDlU2n7fY9DJTUU8gen8g6HrJ3aaHJ5p3yuXguUZTA7G0haKdR9YcmSImTRMM8Ap67
	9Vf/KfRAfiHPITX+zbJY3RG99Dn9+meq6iVvmPt1tC5tCALFnadZXw4AenukPCN/qFVfRrkPoGI
	JxvkmGvquMQ+w6KIAuRg/aM4nVnRXRXADKm1cRAY227dWvR3qwKxkQftIxdtNFlmLOPh1Xkreuz
	YX+UnpwE9Ng==
X-Received: by 2002:a17:90b:4d12:b0:3b5:8c3d:85b7 with SMTP id 98e67ed59e1d1-3b89d2dac49mr1211357a91.55.1796883309345;
        Wed, 09 Dec 2026 22:15:09 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm1792580b3a.24.2026.12.09.22.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:15:08 -0800 (PST)
Message-ID: <d0724476-c94b-4685-86bd-444d73050c14@gmail.com>
Date: Thu, 10 Dec 2026 14:15:05 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_221511_188000_F40CC7B8 
X-CRM114-Status: UNSURE (   5.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> On Wed, Nov 18, 2026, Miquel Raynal wrote:The driver performs every transfer byte by byte in PIO mode, polling the
> FIFO status between each byte. Since spi-mem operations can span over an
> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
> long time.
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regards,
Jacky Huang




