Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F7D606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BzlKqhlH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hy4Ir6w9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=; b=BzlKqhlHU9COi6
	+3ItwOEo3aHykRqVUaAWi55Q2TXw5C9DH28sC1X97OHuRWTChx2lbDN8wVmd4gS1SWGhv6eS89/mJ
	f/69TfttNNs0rHLAhuaYMUU+6kefWRN9oumR76K+oiLFSSGUg3imOJgyUDG94OvSwq4VhmspDSW1d
	CXbS0XR+qBQXJW3Lm6YRkEFxc5uHzc6PWKzQcq/eRznMsk+vFjbh4AWdlK5Yb5c32cbmccW+vVTFj
	tawctMI8BqeDlzdgf51+s+YUtwOMPgzGJyJQrrHVwcadRBRRzT5FUY0sQ4j3PWstJwmxY8T6lpwtm
	iK7iVJb6gtWkW/agyjBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZBh-00000001Kbw-26al;
	Fri, 04 Dec 2026 19:43:21 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZAF-00000001KOB-3chO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:42:23 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38692f62b22so2632998eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=Hy4Ir6w9H3wG9h1wTz9SqfVwNt1j0JFpAqLJ+NepWYRJe/JJENtimYcVr3/TXWLFee
         k8gDR487RvBUlD+muCrAlAFGcu7SJvt34vryQF1PsReN4Ew5YIu1kqiYbgnX6htSrWgV
         03nD64ogwHkSGOg13DzaDyOqubEXq66xC4QBnqvOZ7c7OQTJzoDuPZ0YTQAKAPGBbVLs
         imRNUbE0K62LZ7uJSF8vyyExxu5/iu9efEHG2HyS1Xh+LeYymIRqTql+S/e3XMWLLc2R
         ZHLLs4Z/NCK//IQntN+frOyJ8sPeG0A/sMMqI3kSTnaTnyClYcLszV0U1MxvnnY9Pzz6
         XYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=ouIWEohp95ZXglRqqiSv+OyZu/EyH8UpnbEF1g+i6GTo8+jHXzwt9cdkO3uSUqyZMf
         9eCjMYaPJPGRXNuQV57gqu/ZyDdSaHZnnds+Sr0ROO+ooUKP9ppotgKzVIsivJKvilDI
         w2Nc0wW1AqtDlFemA7oTkS/Z/zmdQAYLi+yCAklmp2NspNgVS2ITjzKJKHzvNWjZQ1T1
         repanULB9hgekOZTqI6yEHqYc4e6djX3x7/AgZfrDIVs6xlLvC5mnq0zk8HV51Eww3zJ
         mkvdn9Gv03vMhXs27v5n7db1otKU/SpcTtjFynRll5F47KQDgDJM5Ynh3Pu9WQKfbgqc
         RwfQ==
X-Forwarded-Encrypted: i=1; AL+hErFYkyw5qfziI2E6Z84Xr5M90MY/quCfPMnlREqnvR5S2LbzLLvwJyA6B5nfZa9XHI3FKnMZS00sUSABTonkJ16z@lists.infradead.org
X-Gm-Message-State: AB4q+uHKPaM5VFqWGRPRLjnFHlB1MYlIanjqYjNVNnB/s/Dj6awU3IA6
	BZT8J3RIQHlTbMqbSYoomgo+mfqiad5Z4TWChyxIIzKQXG3Igc3Uukk=
X-Gm-Gg: AZFdTZe8gqzXhETaLjdI3kGWUas5ZdzK/9vAvWLv4ZDhX/9XeE4KcvQs1eOPGkjbL6S
	aWpvL+JyppSkioksvuxOslSwtAxvtuNsb0V/zG4Zkkr4dcEggXo1FCO8kYyeNZLNcyYpQL2vT7a
	jJGdeexvQLZgfBZojw9mHDNMjCkze5Tw5Z4JacuobQKapMlMtHvtFmmhf4aazkBGMOkVggeYn1z
	JpkCO6wt6Rbv/t9Mree4smIpnQ5T8QJbdcxFFICY9YMWJ1KMmyPMV6wpWu5AhTN2MlnuYplCQeg
	OMAM2stV+3pt3QYAyDAFrnosDaBG1AxVrShEEvYa6+42MDIPhKgqCIPT+psAwVq+A873UKp7rqi
	pLf0WwWFHCeqBLZXVaTu5J/YOilvqbkpJ7ug0PV2S2qWZsYoChUCzv9ZfKRg5eEgO3/zD92Vueb
	EFl57/E5wvWB3IDDDwreRGf50mDNH1+BKiBpujXfsNWH/j85fTZ8VHTYjL9zQ0b1UYMtVDvDEO5
	318qkEcNEtB3q+UYAm2yRIYSyrGSJp56+41UDR3que8vc7294rar0Ds4ClEPk/2ExaCqpZaqpMc
	yqPKTS43v6H8jRSRRjlVA1DrACR3qEl4nI/qSzp7TM7MNtGj85Vg+xFeoa6kmQ==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_114213_151167_973418F5 
X-CRM114-Status: UNSURE (   8.61  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).


