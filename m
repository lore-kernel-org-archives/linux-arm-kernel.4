Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41801606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ejlWGOWu;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J817/UUw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=; b=ejlWGOWuX3U/88
	HD3KgINVjKoQxdCDUmlCnWNCslr376myj/XPIQqujB99H9GqNHtSMvQFZDdORRGHq5oUjzYJPt9Uk
	NglKB1A5mwiv8xBHLNGXgyeqK7qC1mY4io6102a/hFi4D6HHH1w7b/QvF8ZFY8erbrVjXU2g2EXul
	4BxNc+DQIojMKBJcMBNm24NMNIz43K4oPNyD9xl3XyH7/BGx5vLd9HSme6eyswclhjz5Q+nEy1ju7
	OhY/+jK/9n9Jvkth5W/GG/bx+ul+JsMTs2NGr6imluzlNRluDSVM0ymbIkYIxf9vQLX+TbevhY7wx
	RJUag2lWxzC1Qe2hLFQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcRs-0000000AEIP-3kNx;
	Wed, 02 Dec 2026 05:00:08 +0000
Received: from mail-pg1-x562.google.com ([2607:f8b0:4864:20::562])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcRp-0000000AEHi-0jjV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:07 +0000
Received: by mail-pg1-x562.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso6360723a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187602; x=1796792402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=;
        b=rBaCKiZpt1EeFmY9UilolL6/Awe8C1CqO9WvSFRhWHvMJLxP9qsj/8dSHr3BxKvfGx
         w6l9FnHuZM6T2LnymEXhefJ7WzZnN+uk+M3NIf2HoixrVJNanoV5eZtByjlDzDq39Ue2
         QnaWrqwqwNXndfknQ96Tv90NQXnJt8b8WE6aqYVgntw9/p8st61BstP02JfPcrULC0NZ
         H/GvR9ge6wMTKRgnvMfxo5zyU0SlXq7wvFn843MFHE9m+LX+ozltODvI2zkqDiGYnzqh
         tuFRQM9wZvNfenFEOof+W235ckb70K5aCZrcDC7Id0F8dIJABnY3tC/GiLe830hDy1UP
         b0Hg==
X-Forwarded-Encrypted: i=1; AL+hErHgPASiPa9NY6Ahw747P+PF9PLqbZLzbwIAlfbkzWk+XGIOg64BaxYKb3K/Fg2NeAKUgm8/Aux+LW1Hskx2mY78@lists.infradead.org
X-Gm-Message-State: APuU4Z/2F5DgPgR6P6XbvXkDTy9F8uulmmQYPcsnz0qb+c7TTA8IwbRk
	wSdTN7/ThvNRuDM02fB02oyflZVPhR4Blzs/1v+sOatmMdz+dVLdD0Pfpblrmi9h24o/A8sZ2Ad
	WZs6JPirXLFNOe707KNr0UbsAdFVaNb0sLD3hHHu4nBQtzTlAl4GaBNLzp/MFaJM0eKJm/qLAvo
	52UTL7anK0q4AoytJrv+aaXiOzmBqc9sz+e+Fqn79VEPVru1PPJdVbSKZ05ehgcWFfyMCNvaMea
	OEZbaAYZ75kgAdbzIleK8IE9CNL/rqVDTE=
X-Gm-Gg: AZFdTZeKj20cEQLgQNkwMqzIn1zUsoujXGzVJMgxFv39PLyITES0fKQAH00Z1SQoah8
	Uapecmc1cKRygLjbEssIRYbv9CFGraP9pJV/XA3IJC+b6Uy25WOgSdYhzE0QO90/q4PGL1qAbjA
	ZdWNgvuyWMxihZ4pC8Ato4mId+OqBJUh5VyYa9r9NXrc8ImtJz67Bt3Bm2Uy6Dv/yUgPzna3l4q
	kFaCV9B6IQoXsxSIHJpBpux9OA2dsCh3euyF3tG3co6TllXAM246WApR9gfZ3FZm8fzSJs6GwNn
	WASI+blAhja2UYGiooOl8rPDlUdSL58FbLMT4u/kWHOPpVnhAwthZ1msaM8aphQ0ylzmGtXdvUQ
	9YWBl9/Qkly02dzNEsNHo79KvGVv4JAemwjnGRRZPeFbAoUJdtdYBtFeQ8SE0BZa+/1paFDUCha
	ujGgxaCxlQZ5ceDX4n09fpgynyz9aTgP/GuP15FyUE2vk=
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b41c975320mr40609018a91.52.1796187601625;
        Tue, 01 Dec 2026 21:00:01 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b42a5a2de9sm24401263a91.5.2026.12.01.21.00.01
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:01 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960bd17b5so1921783985a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187600; x=1796792400; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t17XrB9V4OkLGaoYtR6gEJ0K/W+z8LeKwLfYfZ7P334=;
        b=J817/UUwmy7WXt1SsZUq36tlwz6n4x1j+wJZ9nV1jXYIAPTwDlPddxHjyVXAWvriaw
         Hk2DRCnqBiHCF/4V4Uu7PD1WuCnDB/7XQDZeZdgcVGxDSMcFPyB99npziXgkbdDl6gUi
         RFJMocPbUz6xvGxtIhaSinO+9t9BF7MM+DGK4=
X-Forwarded-Encrypted: i=1; AL+hErGzbWZ6bY7au5OKwEt9T+PjAMmPWjH9+k6JIBZBM2b6CMhtYSpE+hCxdrH9GXpV25wUAR0ppMvjxhMXe/RfCXa9@lists.infradead.org
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-949bab1631fmr7071215785a.71.1796187600361;
        Tue, 01 Dec 2026 21:00:00 -0800 (PST)
X-Received: by 2002:a05:620a:46a5:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-949bab1631fmr7071212685a.71.1796187599895;
        Tue, 01 Dec 2026 20:59:59 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40ea12sm3015739885a.35.2026.12.01.20.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:59:59 -0800 (PST)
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
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
Date: Tue,  1 Dec 2026 20:59:57 -0800
Message-ID: <20261202045957.4062378-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-2-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-2-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210005_253296_979EF19A 
X-CRM114-Status: GOOD (  10.67  )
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

On Fri, 20 Nov 2026 16:25:41 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
> having to handle this in userspace.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

