Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BBB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 06:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oB+31fhj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbfC+lBQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=; b=oB+31fhjc8Js7Y
	TdPyqiSxs4nI8r/haor6NWfBmtuWHVfQ2THTFTnBwGCsU7AyCLmR3A5ZaHGf2kc6WXHFaAPf9FycA
	rwsdKtbTh0tz8yGb1J+WLXYLqk9sw4aAsiQYXhzJUiZbFKxvFTgU0OlJCKo6ESsAw1Y3P2Ulj7wai
	aeQWn5N4Uq/KtCkfXC3tcs6Y6pIfOMpiDT7EVzWh0QOtNqInlMxgyIKFqZCVTSDEH4ce73cv2ItAU
	oChchNt0yyKJrImO/pbDTzJL5P4NwYxIShMt4cAtE3v8JCk6/tStgih0UE4bdwaxv1j67J0njan/R
	WuxYgiXKJP15ZyiL7T/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXOi-0000000DwxI-0JR5;
	Thu, 10 Dec 2026 06:12:56 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXOf-0000000Dwwy-2IzD
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 06:12:54 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1088873b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 22:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883172; x=1797487972; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=ZbfC+lBQncLKdpRf/wd1aNa5I1AxSWp/SidYvTsqC9vrjJgpYJBClCeY1xqf6G5Euo
         g5x6LQAHGFiinDjFwDqqH02HFK/gDElEwxnI/GZEfJVvioVzS7Oevyb9Tv8trx9FShQV
         p7aglj4mwT1QxRpvseAgN6n+FgcMxX6qcZoozsVAdhQ8Vb4YCizEOz+XO6jG1touJMdE
         pA5kb7W6gqo+ZtAuOniBCyxkDgEuXF8TjZVkK5V9oa7wDef6NZKfvODFNi8beoI/aT25
         dNpv30B0DY49uvQdSvcAD+rS0FgVp5CktAhAGls1e/pM/SArCFC+CLsuIemZvaivgexP
         porg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883172; x=1797487972;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRtlGaipgRwcOwYt4/fJfDydOoeHjIvfi9G80ATAaWg=;
        b=kwFXubaMA08mA84mmi5iRqKrHITpT8JdU0lRdBsInoxo9/ZDaqqWInS7CkPafcWrgf
         NM7yxtU6FCrL3VAzCqf0cSr66Ovd5/2oIVQsNPdpPQycRoRvw5UtibKn7N5ctYQ0skh2
         SSJJtM1PXGVC0pAc78+mhA8nolHluGfOQ9QfSzZBiKNn3NEJd/uObPnPot0L3WcYT4kd
         +Rwjo0NUOUznuQ91JvTyw7K7gs9WGG2IzBIE0VmY8es8qHo10/vBKz36eV3nmC+9tiaj
         EPhiGmJgMj+wi3LYwJEB/T774nEwO+lNMhCF0wNN20VGlpJL6UvrtbmvUYZ2d1SZmVFj
         vU1g==
X-Forwarded-Encrypted: i=1; AL+hErHd3P4NCiLUlRzRISuJZHxJhPsPs6jaL5jVlZqVFPIuwDYptFOzZ/oMBKN7a0PH4T66jj5KjQd5wpHykyDi3KHs@lists.infradead.org
X-Gm-Message-State: AB4q+uGYkg813uIlvHGroESh49dX0y+1sqbdey7lPrsIF4yAbFcM9liW
	+xCo+6W524Gp+Px3HOvQNiv3Zxi1N1zmlMEXFv/2TuOBytkAcPoidMUo
X-Gm-Gg: AZFdTZdAww/UkC48pmfmVIsmTDYR63rOuF+KLvIxqlZImrpUQLpWQ8CZLxNzGLquoCT
	o7leYbEKz9a4bYF9SnhFJYUT6sB5xORnuxZVUV9H+EuVFPqCDvV2H5jU+fTzpU7SWaGhqBfHZDG
	qqex3dnidrUNTEDKiPKPAjqi7jj8DOqxM4jQlSppcfrtkX+IYwG75zCDJYiG3n7CYX9enhh7lPb
	RYDATFvGXegTabmTZuJtn/4Bn68H/gQhFAuZc52jazibxhSE52JqqXHTMffCE5Xm39osn/Vwhtk
	svlEM67KKpsjIo4FW97WBJqpG7UsOmTl6zAjhz9SJE9laEHHamSFGklBN8jBMcZlIKELXG2LXAQ
	a1vfOEFp9yECtMZHxohSFEaj8I3S5aziNDSY0miMGTjnbsi7Hdt8Fhf4oTHSQ1FkvnCC3PTMo5a
	UANEK6nW94MbNxINebopYS2ctHhsTzZsgGTHOsje6ijanaQn2eE8K/nT7b68rQwgQ6xFeyoT6wI
	YZ9aHUPTm2Hlc91Rljnq76fV1hBtQNmVgVaWHvhqjZ1LSawPFTViXwmoITdkXOwkZyDK+PH01+7
	QoOSO+n4iyW/O2FCxuQla49hyKZ7alnE8XumwbQKCNUlbwMv9c7cRYqo8A62PDMpVeJSa1T5XIW
	S9vHV0jDSHQ==
X-Received: by 2002:a05:6a00:1494:b0:8e4:6372:e22c with SMTP id d2e1a72fcca58-8e4fdb4c34emr5596668b3a.38.1796883172515;
        Wed, 09 Dec 2026 22:12:52 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm1331066b3a.57.2026.12.09.22.12.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:12:51 -0800 (PST)
Message-ID: <e75c8dbf-3742-4708-8665-2189d0bc5b77@gmail.com>
Date: Thu, 10 Dec 2026 14:12:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] spi: ma35d1-qspi: Drop a pure software limitation
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-1-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_221253_620309_DF49D5D3 
X-CRM114-Status: UNSURE (   7.71  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Wed, Nov 18, 2026, Miquel Raynal wrote:
> Link: https://apc01.safelinks.protection.outlook.com/?url=https%3A%2F%2Flore.kernel.org%2Flinux-mtd%2F20261030144108.2211604-1-miquel.raynal%40bootlin.com%2FT%2F%23u&data=05%7C02%7Cychuang3%40nuvoton.com%7C4856747dbc1d47e1ecf408df457b9152%7Ca3f24931d4034b4a94f17d83ac638e07%7C0%7C0%7C639306069209928459%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=DjlE6a4YnrEtufhSuar9zul2T4hgmPs9S83mdMlDcPA%3D&reserved=0
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   drivers/spi/spi-ma35d1-qspi.c | 13 -------------
>   1 file changed, 13 deletions(-)
>
>
Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>


Best regards,
Jacky Huang


