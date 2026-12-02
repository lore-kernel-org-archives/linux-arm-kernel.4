Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F935606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IGCKP7CN;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L/D1kvlA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=; b=IGCKP7CNFOhxx7
	7IcdlXtnR0mK4ZTsKsvBeSJRvRsymzk+HpZ+WFVYZmRs9TtvBL5367MSoDgipbdnYvy3rHKBjaKxJ
	FBtj6GYFYhqKbNwIbVt7P4vocbp9JieQbI+pcHfToekoaUQP/0giAElodlC/bNqKWARYxabpRvx+T
	QpkaZOLL5tNIvIOKITAb4AxQrNwRY+cYYXwdYm2z1Q2xt+UYFVDmjLsBYBTGq1lZbbNv/2WH8NArn
	npwcG12Mcc73gREC9fowf+lpSet7avjCC59WH5pGSZFsNEpdIRh3biu6VOWlseWSsahyuS8SeLLYz
	NKUUKWPVsWxeKvoZoWBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTE-0000000AFJA-2AvO;
	Wed, 02 Dec 2026 05:01:32 +0000
Received: from mail-qt1-x862.google.com ([2607:f8b0:4864:20::862])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcT8-0000000AFBC-3xTx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:29 +0000
Received: by mail-qt1-x862.google.com with SMTP id d75a77b69052e-55c38cdd5b7so128500071cf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187685; x=1796792485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=;
        b=OLJ1R6b02fDCe9Fh+9APVsILReg+WZ82RtEzMmxhSmSBidKrqoPIJr6ND8o+UrTZj+
         2bK1IP2/QIz11PuwLHyyqzic9d4tQ2DIYfLgTLuhUX8YPr32ISrqaTe4840WY6Fpqws6
         9ZbeTE6FEa/gzGeOJR63TOqQPkg18qi6rN4UBoPFrTBdSVD5l+Z0CJ8v8OQ//4elKNqo
         FMt4q12wkpTZ6PPbqVlS9ZXkKikxTRAwNtXmjUxwMWLRWewq6p9Y7MwZGbHNQaiUBSQa
         9w3H/wk+SYRidT2H/Mz2WjXxXzYQhWTYN6b7Ayi/pU83EAwpFxd1GYCfvaAzkmrJzdtj
         DL4A==
X-Forwarded-Encrypted: i=1; AL+hErH19SQNgA288y0RDuoJ1sLM4rPovX8oEU3csiBVjxi2cXo1JZbtyfWphY3c6go/CQh3naCf4t1M4Tbzq12jiBKb@lists.infradead.org
X-Gm-Message-State: APuU4Z+eBDYBzgaFORBdKj7BgCAdEVGmyDuT5k3605xYS96D55xyxsFI
	gPg6Ynt/l81ejQL/UHhcT3cYtB44b1TFZEmhga/mvHWLsor61d4voQyeEbtqWG0CHrvDZHFJF3G
	vnQ2nNjXPGr9+qf9pVvc9tphLPaMM9DUcuaFoTDU/izNpm44Y69FbayM1FNpuw5lrCkZpZKtbtH
	YQYzf3Bl6lozxuuyVi0GLRCKdXVn3coCOb2QGt6YcnHWzRS2GBTHDJOik+MG6k4xoPo2wzLfGOM
	73j+VAgMnLzvhjF4oXWgpCbhvol92jIy3k=
X-Gm-Gg: AZFdTZdDB5oKwkv1WS0yC9+kZbnykvLg+26AikgWJgVHWPf5/o54eoiZgR7XpeIaicf
	OdYE0O3XVZN2kx48yZOQmE91HGXHmzqwfn03d/FoKdOdWzneEU3zZF/9MUWpH/HLVuL8r/dlNjA
	PmM/9/sY6Ni12siloIpgGy6qLtJAnCxH4S/7BSCikCcBWFqU7hnVuFzsBPkCNy2FVByKzXPK9Oj
	hwLVHtyOuj6GfJITVsZLq9P/oYbyO5Q+sRiar4ZQGzJZinc42xD9BQgTfMTjLwz3mPEqdwKUGzi
	mrR/hqW5P/7fg9IUX9IPYtAkzTWhNWKCWR9FKTry+TIRfwnqfxDIg3C9m8swElzBOv/Z4Z7GwFz
	ceTz8YEq371MfXkLfEY+/Mn6tSGLu3tyOVKJUbuvCEpgxXT6v0WCIkNq4OwAnHDJK4qYimeSzfM
	Uw5i5VoucbUEz5IrZKUPM98aXqHkA7of4gsZ6kZqo4
X-Received: by 2002:a05:622a:650:b0:54f:8d78:4dae with SMTP id d75a77b69052e-55d76ab07c0mr778712831cf.61.1796187685342;
        Tue, 01 Dec 2026 21:01:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55d7882cb70sm1966201cf.26.2026.12.01.21.01.24
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9213e04641dso244114536d6.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187684; x=1796792484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF78F4Xell+Lj6rAUZLsyJmF0T143g7wxfgwBJ1I1U0=;
        b=L/D1kvlAnbs1BRWWS0gmdnNVBxooBY6/pQ7/M20nupJcpqoPkcgPNxNE/nS3vUaZzx
         ylQd8mrUq7MY6q6gQpohgfxsHTI6+AhPxxNfMyD7VKZPnLiMKnBhkVUm4GuHhBaqPT2W
         ltpLNKQZww+CST2vp/i8YNxk9F8ZUtZOR7xnQ=
X-Forwarded-Encrypted: i=1; AL+hErHs439sSAWUG/Fxrx0teA6rjnJzhH6FctLi7A0NU+bFJD3ETUjWYNuFFBWa7lKoX0HHj/U6cCcCAnw/4FzPkqzv@lists.infradead.org
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr526439096d6.31.1796187683885;
        Tue, 01 Dec 2026 21:01:23 -0800 (PST)
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr526438796d6.31.1796187683263;
        Tue, 01 Dec 2026 21:01:23 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm185529886d6.42.2026.12.01.21.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:22 -0800 (PST)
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
Subject: Re: [PATCH v3 17/22] ARM: dts: BCM5301X: WXR-1900DHP: specify switch
Date: Tue,  1 Dec 2026 21:01:20 -0800
Message-ID: <20261202050120.4063837-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-18-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-18-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210127_036779_93783228 
X-CRM114-Status: GOOD (  11.59  )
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

On Fri, 20 Nov 2026 16:25:57 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Use port 5 (gmac0) as the CPU port. No MAC address is described for the
> board, so gmac2 would get the SPROM fallback et2macaddr, which these
> boards do not set, while gmac0 gets et0macaddr.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

