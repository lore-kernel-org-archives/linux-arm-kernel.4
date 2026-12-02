Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A33F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ppZ2H/AK;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UP0IL+Gg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=; b=ppZ2H/AK7l1TeW
	Xv8ZpdUQeh/otkB37VBPwddNmr8Gtz8beqjUQj8bfryeouH+TIf79Fop5bGnQOwPOjM3fK5V8JdEa
	5eenjGLqEMcmZ1vdF+2iOqSE3r8+yLVbiRS0cqBBMlR548cWguKYJHVC9EB/D9Tz6eeyIeZ+0D9bR
	ttV4W9pec16525LOo1OMajjUktP+M+0DGI3oG0zQzq6nZoNr+ViN/K+OwBBSz5QZI8Ep4JVHeL1/o
	OJjmqoxpZ1YEsUe7rKWMb+lKMU2jvDUnzvUbvAilAzHZbwSKZpr7LoxNHt821plEMTn1FgP10suAj
	tK7aMfrtfkzxpxFKiH5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSa-0000000AEYF-0uNz;
	Wed, 02 Dec 2026 05:00:52 +0000
Received: from mail-dy1-x1363.google.com ([2607:f8b0:4864:20::1363])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSW-0000000AEUX-2mdx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:50 +0000
Received: by mail-dy1-x1363.google.com with SMTP id 5a478bee46e88-385d8a00598so21772856eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187648; x=1796792448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=;
        b=VCVgHmHixOpUcuVbpsvbl+dyTHAiSWFaAy4TcNv7TPF0uHb7oCGnDe7iU3rE+mwRc5
         2aOpDshKiSXZteKmBYrSo4hYBQA/nyjEodJ/l7MgWlF29iHW/6qyhJxlkdzVQb35+3QM
         IBURSCASK9eTcWsTqyc4g7yDghuUsxUOzEnd0u6IaOkbwHRg5sk3IxuMJ+yzyQsm+t/D
         kvbRbkq5D1o+1+hZ8YPI8LeKufefGwG7a93SSsCtLB5w2dF/XQ4KovY+Ymfc6bDT/emf
         26kJvaZahOD+Y41KbnUpmW/ujdmCpX1m2pbtk7j/z/SXTyBBP/AQKUOo8R6BY/w05bD4
         LZ3g==
X-Forwarded-Encrypted: i=1; AL+hErHEUVgrGrbB0ROfXu8ErOOsAO2gs3TL3UjbLYngpmHYdGkuhQqOaJZhrI91oF6VRdwG+x+H+jb+Hyc4++/BD13f@lists.infradead.org
X-Gm-Message-State: APuU4Z+U4hQK9xDGPb+K3NicLdA9AZVLanenfAQcA7xQQsR6cDxBgxgi
	/s43hzL8If4Ffdc9X4RHKgHNnyMmrmLTpOButPCH/Ucpz/hyVQ04eDI95LNcOZahkZDOWZDAUuD
	wuYga2+3sMbKs045d8akDdrAU0cfy1yrf+MzUMfcNAQDZCK82lPD5Ndzz8e9gXRKAy/uYgJ4R8w
	70tbwjfz8o6geb9Kq+4Vzp3ns44ievemccqlCBlJcwoQBf0905NUitXZ27Swsv+Ce8MrB6/yfs2
	0TfilbOh3eVVJV/a4APPX5JruHnUWS8nzQ=
X-Gm-Gg: AZFdTZfE/a2mrdM7GUmbvQ42c50rdpPkx7//SS2eeI8SLIk2COwDJnmSYRAGqyAHnKn
	sdrXnkrij8dYFo7iCt9xJfMzKJ/czrebwV3HPnO7d/6v6l/eViPTx33cX7t0RRdv3z+rSNiojcG
	o/7ySKLdrIQiEgB997wnnjEBxbKBmeKEocgcj0H+w0EtwZIn9dzemG+4DOY+DgYY9FIXgM1QeHg
	43Z7IDwiuuSwBhxPMSjhf5I9dJdDAYBW2YM3msSaxj4VN/aBZhnT0O5DBFoMJpXGf5Fyg09DqmH
	V9emdi3n/RskuFqqtWg/uH4kB2aQrF2ps+6hM5F1GPpRNxEcTGwvQVquSdtlG5nbFSxb8aPUP7x
	0fibkUm18Sn4ag5F3ib6VTGrlXOLu9OjZBg1PQW7s+uxf+7mCbddcLN6k+k1DEVBFqTe0BpMgoY
	xbyMXAAwHcfG1LQVEchXjuHQlxIDWDlhD8LjYjVJY+xDU=
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-3870db0f2b7mr7357464eec.15.1796187647357;
        Tue, 01 Dec 2026 21:00:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385673c6e98sm6343579eec.16.2026.12.01.21.00.46
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c5f10ddso256358031cf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187646; x=1796792446; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jX7q2gSkJ6NSxND/kbvQtiCHo2lLmlA9ySR1Akh3pG0=;
        b=UP0IL+GgiDi0PjlPWp79m/byXDWa4DK32AYAifqKWNrG9mZU2u8k6VLlN+rGaUwACV
         tXQ2Hf3TMQL+6klH0t9arjMcbweqpELosdY6+TFnnNMUAb1dgZrp4i57GRUxbCRfjUpU
         c5FB0EyZFp7rKFs4RBaKn96Zkql8Jj1zyYRuo=
X-Forwarded-Encrypted: i=1; AL+hErHEjfyyJvnBJSyNeWNh95V70yq24OJnvUvI7GvYppTcbotGIjtNmNrp8kgTqLM3XUcCGqS888DyCh7NdxmMxlPL@lists.infradead.org
X-Received: by 2002:a05:622a:a0a:b0:535:2314:6280 with SMTP id d75a77b69052e-55d76a1d85emr719686291cf.17.1796187645900;
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
X-Received: by 2002:a05:622a:a0a:b0:535:2314:6280 with SMTP id d75a77b69052e-55d76a1d85emr719685671cf.17.1796187645527;
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7888fb27sm322751061cf.25.2026.12.01.21.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:45 -0800 (PST)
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
Subject: Re: [PATCH v3 07/22] ARM: dts: BCM5301X: phicomm-k3: add nvram node
Date: Tue,  1 Dec 2026 21:00:42 -0800
Message-ID: <20261202050043.4062894-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-8-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-8-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210048_734000_8C109190 
X-CRM114-Status: GOOD (  10.99  )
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

On Fri, 20 Nov 2026 16:25:47 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add it and set the MAC address for gmac2, to avoid having to handle it in
> userspace.
> 
> The nvram size was taken from a boot log posted online.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

