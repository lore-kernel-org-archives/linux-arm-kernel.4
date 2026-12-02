Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F1E606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n3Vub0D2;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JgsAwOZ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=; b=n3Vub0D2FlTGbZ
	rKyU7X1UdmyOMs2Mrkxhr1sV9XTdBGxpuyALkBjDyHrjwd7wtRCwu5HoxAbtFFt7352lKPjke5mdV
	8H4gA6G6esTmKSHEudJwqa5dRjeF7YX55Nm2/yKe1vyvQ7D86k+S4fCpeHKYsZChuN+bxEuDfNKOm
	2fUhCFuZRmB29jlI9lsa6fN0x2htTCoSOq9AwMs7CLaLo5QJk0VYX+LUq/vl2hfOyf/sHP6LZbcKV
	c7wc0YvCsb2uf9cSK2omHqfEPBkt0vT46R055H1EXrZBOQ1TB3+U1JiPbMyt6jNMiEWUK3gQMfig3
	0hq8z4w2jp9wK1b2q9nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSw-0000000AEvv-24Qr;
	Wed, 02 Dec 2026 05:01:14 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSt-0000000AErd-1yAZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:13 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cd69954c755so9090102a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187671; x=1796792471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=;
        b=ps//qLydpAW3NUHFC1cxl601dCpWG6OUN5mfOaiHpXhkQ4MFqR5qhXZuKANh4QN8MF
         ab+84YV78nX/ShymvbEZ+2Pb/R9Qokebxth5bblyAH+l1h7VJvn3R6pcaEybOG9GYlLf
         qldHQGzePmscmL7fTwMagKjmK9G28h74FyyIVD9XcBlVsysOOHDNJxjfK5QnXEuA/hen
         bKcpg+OmUT4UeWsJ9I6VBJ4BrcklFTk1BIqyFoY9MREZ288gOAp1+uAc+B8dE9IMsKri
         ndZYIjA/cRRTdBOEk1UUaCIo7njHBa/TdWupPDeEfCcmgRVlG/Ir5BEZYqUu2VPJx+ny
         6E8g==
X-Forwarded-Encrypted: i=1; AL+hErFs84016t6f+uDZGi/3/DN+ALUlBtu7kppe9HCTTBRCXpdUqJvB+3ImkOaFjQrSOEpV995TcTCtPjYmV8e7xxce@lists.infradead.org
X-Gm-Message-State: APuU4Z+Hi3kuNuHweM0p+J6HLp8D4mZIrI3ZlXWFK4Fuji1idN6C7yjZ
	DEpOVtIMPD99YSuf4oaZjs4YoNCLjOBZOG+JiQ+2hU7FJVyRRrs+NJizD/TrMhJbr7DB7vWbeJ/
	JPBey2D8L5jTvMRRF8f1c0P2riEnRykXlugdiO/cy3c2UtMTaCVMkvfmZP7aV/pEdFBI4gbJca7
	C8K6fX5IMEeY9bN6f9zlNgquq+Mj4aVSHUDCtDlYqMBiRHk+al3CRLPxsLGyWWv9IsMytahWL6f
	hZrYDOMS62r3vmb94RYwHFlpImgG1qW8KA=
X-Gm-Gg: AZFdTZciriBmEX3RmTI5mBZWtZ3JUDBDPYR7Wv7/XiaDHrh21BwqoCVmSFdfMIYCqqE
	T2fKfx8J6iiKnktcRfp5E2LRUvglMR+RugnkK8rVxDf4wlAfYoBeSADq00NsVB/Y3i8TMJSBO2J
	WRnmDyKzCj2oeuoQ7nnygD3CELbHAcKYN8zW7pbaO2mB82HhndjlbMrJ0DfvqkV4FlPT0ZskSzN
	WG9M7Ol6DTc46OvWpmJUkWNUu0Q3EEQIbJQEbqUUBsd7H7G4LlCId+LvNiUgLXYU3cP7UDysN02
	9HqJo1fdpLxEnm/4NlvBLfKMnR1iB6vcRbE6yTr+TQRR2uoIdfbxowwMHBfI00QKZTWT2JhWesJ
	aOVLev1jdrwNkUxeTTBRk7Adqqim10oxmK0jqLBJjM//mBWIJguClzgh8VcBizTHHWYmK9SqntI
	9tHLj56a4RYocMunwe+98KClQbA5YwB6NMSH7bqkyQ
X-Received: by 2002:a17:90b:1c08:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b41cafd549mr37904845a91.39.1796187670712;
        Tue, 01 Dec 2026 21:01:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b40625d683sm25977923a91.3.2026.12.01.21.01.09
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d62b80650so292399181cf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187668; x=1796792468; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcHaVKUmFkNjxG7yv3Jm795joibtOJooW0ah0fhLXfk=;
        b=JgsAwOZ4KzYb/wuaKkjeL26ZZtBHadZWx+H/NT4pnQQb48tI9eRU98KxY+iYpqiSQd
         rZ310Z4arLIfHxtIACCo0fAu7P7LwSTOAYbuwCei0gcEKdL68Kf2kSZjux/39LHzmhoM
         PULqEbOtkBuZdPWAejdt0U0Ia4Wx09FyQIAn8=
X-Forwarded-Encrypted: i=1; AL+hErHmgzIp2HrLCk0nOtbILMEm9Nj7vkHaFO5QWD/5PVnXK8kPIIhFzrovg867np/8hd5JZqwF04grabKEa2WtWuLv@lists.infradead.org
X-Received: by 2002:ac8:5f85:0:b0:536:5663:5558 with SMTP id d75a77b69052e-55d769326ccmr742110671cf.7.1796187668455;
        Tue, 01 Dec 2026 21:01:08 -0800 (PST)
X-Received: by 2002:ac8:5f85:0:b0:536:5663:5558 with SMTP id d75a77b69052e-55d769326ccmr742110351cf.7.1796187667945;
        Tue, 01 Dec 2026 21:01:07 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm327794521cf.9.2026.12.01.21.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:07 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 13/22] ARM: dts: BCM5301X: R8500: add nvram node
Date: Tue,  1 Dec 2026 21:01:05 -0800
Message-ID: <20261202050105.4063409-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-14-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-14-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210112_313277_5FED3647 
X-CRM114-Status: GOOD (  12.69  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:53 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and assign its et2macaddr cell to gmac2, so the MAC address
> doesn't have to be set from userspace.
> 
> The nvram partition follows the 512 KiB boot partition and is 1.5 MiB,
> as on the other Netgear Northstar boards.
> 
> gmac2 connects to switch port 8, the switch's IMP port, which the next
> patch makes the only CPU port.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

