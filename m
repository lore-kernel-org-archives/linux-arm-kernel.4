Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4927606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DA/w7nBA;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cR/uvCjg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=; b=DA/w7nBApHE953
	lJyDmP3LI5+gXB6VJ9kNKwVM7ZiDgWYzrKAjH3mY7+ucRTWFJwhr/KuxhePlawqN6awROl2y77nMj
	tGlEg/aSEAcDJOjadNaPYPaUS5dS/VSKZtqVNuTMHgWLou48o3WH3J4INHIuTN8tK1fSEj/ybTteF
	aOR4+pNVwijFFqJt2dfYwvO78CWzoP8gx+mdUiJO3Scjm/ap3AxInRvKU0LNuX0Inwobnir3mJhE4
	IlqnKobYwEBaNW8U5voEW79h8f+WBMtHzSVZVIEaJpzZCZgAbTHhn7kR1R7+NhUXvrWkKTIpK1mfl
	FZImySjojKoATQ8pSy3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadEW-00000006qkS-2ugk;
	Mon, 07 Dec 2026 18:14:40 +0000
Received: from mail-pj1-x1064.google.com ([2607:f8b0:4864:20::1064])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xadES-00000006qjS-44G0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 18:14:38 +0000
Received: by mail-pj1-x1064.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2408899a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:14:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667276; x=1797272076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=KPV9S6+n+jQwpoJx3H7uvVPms5cVQg3V3bP/q+xuNK8bV0DW9obg2fnJiFnzMYhbtE
         9sTqVWWWuNFizeCy26LfIa73LjOHpkiaF0EfjUmTGABI4CPYU1za0RG5WD/NRYaUXHYy
         n9kfsZdkjbzwC96CI8kGKiD/OdacXJc5bKhPG+L7qOTyucZyuDPhqmuBlRU5ZGxsyitZ
         1pTfjxAV4MoQ0Yh6yfLCmIvL6S9GmCavHf/RHnFNVl+DDu6xl2BauxbDCqZku3AxkvAJ
         +uVqg3/rr+4kI1JEqsmu5h2Yvjb9iotqi/Vux40RIojxoITzHSDRseVFQeiWxjTB+LDX
         v8WQ==
X-Forwarded-Encrypted: i=1; AL+hErEVFLFtbnfq96uxq74H3HFAam/5WcVWlRbvHlojfNElHo5Zx7OivrExxrA1UpHCh04FU8l58H3xILd3npUc9qnQ@lists.infradead.org
X-Gm-Message-State: AB4q+uE6ZpTo9B+h4lpBH0ZnB4FHz7607xKFV7cpJzoV9oBAloMZ+7nz
	hj0qsRntMtKywmu+d/WypX1GX7/t8QE3gpPiq2qmmrTBwcnBgdwHWnQV7ngQa2sVBLVLqpC3uKO
	nNeRUgLO2zvBp4g7grOTKzS+JqBILg8p/1U8sYnjPf+Mb4At05kGhlbdk0SMSgztrQ8/h0PNZQW
	Sc64DHtdMI+qd09OpasrVBsh6KfSsOyUy/9fi6ubYfWsNmgFRz/njvy6Zs9bumwb4yCYvkvbfzC
	O9bi+1B2BQV9pG8od3P1EQZ/ab7fiaUO+g=
X-Gm-Gg: AZFdTZc21UrCosiVbIkC0avTli29MosXj1KKcRWKYMiVIZ5GWEmqYcrB4CdAwYAMCX9
	ML3eZnNw/htjACLJ5MroaDvY/bUblZqYbuQXL3R+2LQmSls+hq1Sjw/xN4dDmv5TAXW0MGPyshN
	LBubHjsXB8VxMQDfMX/GbL537zGO1kOx8y2U16N+JK+bp98en1EpPcEwMwrtEwIEAS0bepie2i5
	eZihOySAZT6QhwN7MHwzT2vXCPhRutUTql054Ql04hkAB1QbUz8FXCBULM7vIKbSq1yNn5RBLRG
	vGdErOlKKM5WNsi002btzKTr7CvQBx3yK/nNlbsS5k0aWEtXPfd5wR3m0pD10bbB1zXPnqchAq6
	W1p0U6ZzndPtv+ug7JYIvxknBQhx1/75tKadnNi4/mtIXeBVgHNjcWI4kYOVtpCQD1lCO6HiGCp
	SLSPeCsoyImp8tSj6bozP+imw7FcKqhmo/LQPDCC5d
X-Received: by 2002:a17:90b:3808:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b5e069f124mr10914257a91.47.1796667275568;
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bbd3686sm166401a91.0.2026.12.07.10.14.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:14:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso3648160b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 10:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796667274; x=1797272074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dnzs2260NrbL8sHI8/EW0hhOqclD+3JjBRA8BBDaTMA=;
        b=cR/uvCjgsURkCw0UgxxjS0K9h/pnEVhyfwO9HdMgBH8n05KpkM4MfN07txKqunb+BV
         Ix4QOsnCBQcfFwFd8dOpM8nQ03Ym/jWwnD+0zjpvafXMPjpc8TYgbVlGhC4VVqWGgFeF
         eyRA4XYF2CD27I6OdnVuoKw27MBenxvu6bE48=
X-Forwarded-Encrypted: i=1; AL+hErGR46VjTr7VmdVAUzeEPyzHqBA7PI+Ug8ZbjcEIKzKR4rtNJ5+4oSV9c2+0lS9kSPttdwxZXIqSM9W7e/nuTBVQ@lists.infradead.org
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850653a91.52.1796667273835;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr10850641a91.52.1796667273383;
        Mon, 07 Dec 2026 10:14:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm357597a91.11.2026.12.07.10.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:14:32 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Sander Speetjens <sander.speetjens@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Peter Robinson <pbrobinson@gmail.com>
Subject: Re: [PATCH v7 2/3] firmware: raspberrypi: Register PMIC hwmon driver on Pi 5
Date: Mon,  7 Dec 2026 10:14:31 -0800
Message-ID: <20261207181431.768214-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com> <20261201-hwmon-da9091-v7-2-cfe7a426f645@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_101437_015504_8E16E093 
X-CRM114-Status: GOOD (  11.16  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Tue, 01 Dec 2026 20:40:52 +0100, Sander Speetjens <sander.speetjens@gmail.com> wrote:
> Register the raspberrypi-pmic-hwmon platform device
> on BCM2712-based Raspberry Pi 5 systems,
> including the BCM2712 D0 revision.
> 
> Store the registered device in the firmware state
> and unregister it during driver removal
> to ensure proper resource cleanup.
> 
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/next, thanks!
--
Florian

