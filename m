Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED742606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l2dnYi2e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjJRXeO7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=; b=l2dnYi2eWQzb7p
	YMUMuq8rBsDBRyUn0IQBJqqnfX2HAi/ZvlSVvGhLYMz39E+oNStFiz9SUGbTe1Of59e9ForgeOvwV
	ZaZEoew3iOquuMPhSmdowx0hHquJ/cHnUwqfANJ2uXaWbYkxNSOe/YEcBRQ7q5B5lbaq6X79wan3h
	AxZ1Byi8IceKarPlOdHgyZbDmyu9W6k64DTFLY8wnEwCYxp1g0DJ3jlAuEeTo28133O+CsfzGTwcl
	Ikhad8mvRht3IjJA679t3HAQ45BDaLdxazio9QMcULDQ7Zj6+evAPrG5rdSVjz0qjV9PCOS9qTLTZ
	BUrYUlHGt2/1gMzzlWrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdV5-00000001nFA-0aga;
	Sat, 05 Dec 2026 00:19:50 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdUu-00000001nDl-3N54
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 00:19:35 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-387504e1934so1638329eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796429967; x=1797034767; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=;
        b=AjJRXeO7Vl3YmnzA5gQ7al8d65p1U4fLLWp1y5si3bV1xoxvAAa4C0Y/vl9axYf7ci
         ILFUGnGtGRdYaRa7OpmSBxPBh5krVTl6FkVYc1tdGEiZuBTlXKwMdQPM9vcJ8KAPE/lG
         Z5nvdViUEIhhpUZxIS6tdn+E3Agt4ehw/5wcyTEJk/YT2ahg8c2uef7WBx+ho7oRHfDM
         ohRYBjDb2o/ibxbPxAQPwE3DQBH/rNkI6fMXfFLs/EzqtR+0TLxayZJb/+eiFjPQzx4+
         Xaytv+DSrRr3bpAE/3sjkNuqaQZKldbp1Qsbqa3HRFxjpWOjwyN8zdk1716jSjmboBTy
         jHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429967; x=1797034767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0juXx4Noh2KlO0jKM/ncsj6nWrf7QIRfFAdcE/2bLW4=;
        b=jj9qj4I0KWaazVC55pcvjaz1KRc2KjNuaChSIu11cmn+GKJWPsh9ZD4fCTr1us6rV2
         A5N5J5XqJrK9EFbUNoeUFVdRlaodHVOYuSUGBrDtOvSRQmJTS0r4bYjtiFAY8YbP1qSd
         wrUA3+t9/RIdN9HLMPrxZ0N3CB25TWuwouJKSn8WVYOkPsdfdDxWSUIl3vIXcyKKDEBH
         VqsLp2ZEaN8Ja48yAj4cwP6dka9gjuXoZmNuIRiUqDubulU9P0lF3P9M4oujVY8LCIuM
         LAg7GGZmfVlFxVsqiRZFOC52io6xl1l4fRVBl84oXF+u33klW8y//d2MceXgpaixTpQP
         uf5A==
X-Forwarded-Encrypted: i=1; AL+hErEu/hEy3IkMcXYk+0ZJFdRFFEZCu9jAI4+rQBbNf9JeUFRWkbnb4iOY0E/yJ20UaPAHSRSo70mRWLBF8IBgeyPq@lists.infradead.org
X-Gm-Message-State: AB4q+uE3lxZIdvjPhK+S5p+geBBwRMsvj32isUWGtLinWBGQf7SzcpoU
	yLfRcqKUNPg16YgqrZW6PFKjNKVk9IPipwgddWazgRgze7uX+LymsDz7
X-Gm-Gg: AZFdTZe2K/iyyZkCrtmum2JbEROYtLPLVCK4QL24jZ1ksezvK7Ta4Cb5nDWWlfGzNO6
	rfcdDQndrh7aU/C+GsxJxZUcI8hGrF+qVw/yunwCz9RfSJkhaOGQFAtQOY7RAPpEl7C8DBGy/nm
	SfjQ9Etp6BSzICt1lb53DdeDYkyfgqaxAUzvwxld3bB4Svj2ugx77z/wd+Vh09jvQTuHcCn4u/t
	B4Ky4ML9llV8J9aBFwgEqTvh9N44NAW1+tEIroJ2BY68Jn2+SU91FNd2HeTZNlsAYnqZB36NH5t
	HKetDkOJ+aBxbxpeSin+tJoYBdf2NCgRa/Ywr/VbYRrAofwSBvwqZJzf8cr1Hd7Vb0D3Zu+PRdZ
	1UKoPAf7ZJGkH3uN+aOt+QU9OBhrLgh4IfeZo+AI1bzrJhS3CRwFjPMl7G0qmUgoij39DRLvHHZ
	anRTY9TjgX/IXxSAVVcBW7A91qZu0xcAA5tXTOhSRySdcgrGm1XGjObok1yn8FM0lVLkViB/Xsh
	v6AKpnMOqMWntt00avx+1EC9vZTDVIjew+8U1o8uAqao/J4euIO0NZ0y0hKQwMt6Sj5gFfmendF
	hY0IRkX3yzuZPasgkFTd2EZwqaYSKmuQ2XQ5tEDP1RxMs+vExOnQeGUx7jiPFsPOKTHhDVSGkGm
	e
X-Received: by 2002:a05:7301:4307:b0:378:1191:43ca with SMTP id 5a478bee46e88-387521575a0mr3386817eec.18.1796429967433;
        Fri, 04 Dec 2026 16:19:27 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm13654346eec.21.2026.12.04.16.19.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:19:26 -0800 (PST)
Message-ID: <18496d70-6722-46b0-8db6-37b8d561ae1f@gmail.com>
Date: Fri, 4 Dec 2026 16:19:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/raspberrypi: Pass NULL as the unused vc-sm-cma
 result pointer
To: akafelixab@gmail.com,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel test robot <lkp@intel.com>
References: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204-raspberrypi-vc-sm-null-result-v1-1-a25cc4451bcd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_161928_908053_56821A9C 
X-CRM114-Status: UNSURE (   8.57  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 16:07, Felix Huang via B4 Relay wrote:
> From: Felix Huang <akafelixab@gmail.com>
> 
> The VC_MEM_REQUEST_REPLY call does not provide a result buffer.
> Pass NULL rather than an integer zero for the result pointer to
> silence the sparse "Using plain integer as NULL pointer" warning.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261202053807.uwQze16e-lkp@intel.com/
> 
> Signed-off-by: Felix Huang <akafelixab@gmail.com>

Thank you Felix, I folded this into "platform/raspberrypi: Add VideoCore 
shared memory support" since this is only in my tree and linux-next at 
the moment.
-- 
Florian

