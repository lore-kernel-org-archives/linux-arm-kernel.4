Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A56B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1aUjyKe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e85TZLmc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=; b=X1aUjyKe2N45Mn
	T7RABaoOwjlj5uM7PFqwtv/SYlqnFJwHGY86QLUgzJBe2zVbNQWi1b2jP+Jc7AJ8pMFfmTDyvMNjt
	bKY1eNP5sMpAbAGSkn4nzmjjIM+cQOJuWWOxWEfHSTR/+evl0CQmC9vXW5aZrE5gSQ4Z92KhLsKyQ
	WdpimGjuSb0LbC76TqoEfP/k/oDx2fBELFJ1HUJ/ddRDxrKeWUD+7KbCCHll1YAZZsN0ZJ7mLJigk
	B0ofPQFq2GQKZrhdgsPWryKsaohbk4JLkwCEe1JuSvHBRs7QseI+sTRhQFH4ZAQVk/minB/1jADJU
	7GK140WoZKeUuIK3/4cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaybi-00000009li0-3MVH;
	Tue, 08 Dec 2026 17:04:02 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaybZ-00000009lg1-3FGC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:03:58 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386bd881d39so8705284eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749433; x=1797354233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=e85TZLmcljOZL+tLz2NnwQKzZaB5FxSQ7ccKSTCrH9gMs9xMp2ttYQvfYgwmLVPns2
         y2vNk4PpRziLjWL+ZxOOiFLfRUeJMoefK8d1aTqEgKKW+JJrY0e/97TsPwp0+oQT/q7M
         iKdWKA2OLsIeb8zhaRxVxsnxmbIg2JMQ71+A3p69UTkq922t0iS5yZaFu/l6oEDKzFGz
         6snzLNH9Atc5lRZ9WCk5306xgArZ/fqSh2Kwxf40iZucsEWbg6TQGgr64caS/Ktud24z
         dx4tZeIFFw1rL+7XG4K9PNHybWU/n4LE0S0qIcEvQLY5/G0nsiI0TJbxiPlcdL3Evk3K
         Y2rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749433; x=1797354233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPtoGmg9PcKHcgXhwPumZCyGeZsYoBeuyNIW/RiS0Ik=;
        b=1HAg9SUYFT0mY0eU05DXpsyv58BjEgLPebBsip8/rCizNvsehh3eQ+jImCIrjWPst7
         MGCZFpkD5LTxn+7+KbmtXGer5YDmKiw55gjdC/ZwioatGq23SKRB3uCNFxEMi4AQ2WOW
         3ZPBhNFSuYegcZiuZnD3WD4JnOXrM2+W90K/R7D1s7j79qSadxBN3I7k2Kl8frDqnNBI
         SE7ZrkD/efZMtWKhdxirtG5MmdkDxi9fDVLanREvIUR3dl9V/ioAlcTy5W+EasEJXyiI
         YlS3e6sjEJ5Se0XuyAA1EtAKAvMpvqDQqAlq6/yZySOjxjBGcsQ/6aYFd8N90dEK6+9H
         oW/Q==
X-Forwarded-Encrypted: i=1; AL+hErGh0ZeB72Y4HEmyWPYEmiF47KSnNT21pvs7sxK/YDSG5UOOmPzLrnwCNPpHNjbDN3djrRLu1oVfgr8oxWuX8DO/@lists.infradead.org
X-Gm-Message-State: APuU4Z9UkuNfMRf0DXf6267Q0W//Fbe/JPqhPsav4Ljj4aWdJ7uWF0NX
	ZJIvWGQW5txlgAQaZWw+CtbNMG49cJqXC2iJlIrJn7NtYGZZLZHyMsLF1MFGjq6z
X-Gm-Gg: AZFdTZf5ILKklXRs96jGch1J/DY0v0nku9W5kbye1aktHf6Q2GU6TF+5xaHLZYAKxsf
	yBHlXOgi+mYzQegu2fP4H3emdyt9MgFGRcEcHK9ZHdbJuujSCH/1whmegy+hJ3vq5fSu0he0xqc
	BIRQXSQJQ8vHIw2l2vgHbF/tM0cqeP40Fk+Yl/z7cwyXMNvhhRK70eZo/rhQsMFKcYtKbw1rskT
	YXbOyDOytAZvIfklLxw0KpoWUKtiyOPhCHs5gvZo0gFIvtnGF/6TSE+e/XE33kWXt0Iuu/VJTp/
	exzcVr5qzzk5RIJ9IUljqF7ydpSNEBgcMMuwbcQfw6fCm0xTTqGDNQJW8UxmO3uOcK9Km42nEPq
	vNyGcnbUAcQ0dJWH4iP4fg80h3GWQG2boYeFvWFFysSceFp5fRfG1+fXc4Ye+VOftCoYTXfRDbi
	mcYsnuDL8ovxX4xGqYEkCmqzr8b1JKpelVsaseCh4Zb9FWtBrCG+g7HlpQnvD0VN1Nv9FwY30Gs
	rYQCYYgbRb+lZY3pnCvOZPei6h+Ub+FwfpQ4lM8iQa6iqyiDsm5hhdz1oB53XqVTiB+KNgopd3Y
	stlDI+NMN/pG4NOWI3UOJ0P6yrmK9g5/DzJhxD6ovLn/atVNDAD25WTsAcwzzWS5GwU+UiI3Vsw
	=
X-Received: by 2002:a05:7301:da86:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-389bc5e784dmr81642eec.38.1796749432745;
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm58512514eec.28.2026.12.08.09.03.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:03:52 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:03:47 +0000
Message-ID: <20261208170348.1280760-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com> <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_090353_805686_7F9A31A4 
X-CRM114-Status: UNSURE (   8.33  )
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

Hi Angelo,

Thanks, that helps a lot. v4 is out:

https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com

I tested it on a Mini B from RAM with the root on the microSD card, so
booting from the SPI NAND and the Mini A setup are the two cases I
haven't covered; your Tested-by on those would be very welcome. Note
the NAND partitions in the Mini B dts are those of Simon's U-Boot
series, which matches your setup.

For the timer: with v4 the kernel should say "arch_timer: cp15 timer
running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
clock (date, clock_gettime()) can then drift away from the kernel's
when the firmware leaves CNTVOFF nonzero.

Looking forward to the Mini A patches.

Thanks,
Weihong

