Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACC4606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ay2qbUCP;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XIjWXd6U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=; b=Ay2qbUCPNprOnQ
	mVTHlTfkvK5EvwRbgHNshCatTCAsi7OgmbUpKf2yNF8ii5xoRUSZgTXvP5b1nPorFHFgedTUBMtOc
	ZBCAEsiLtfA7hmjKGmjStctyPjAgkwCFNfga+9gcfY+9Ul7F6yAMl7BnuPE3828UEXCx6iLESWt7f
	qlmnYffTpmbvpkWsvStbVy9HmiQGejbTm1mkJ9wJKrVFtMzszHgcDnxVMVzVVkFhdjsHAxQvgKsA8
	phpq4ExJzgU3hHLktZPzi0rlZ1pFMcUSNsMHjUD6raOXuhRAmutn/snv5IAF0r47o5rST+4wXUr5z
	L7y9i01GuLP6NtdXtKCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSL-0000000AEMh-0VpK;
	Wed, 02 Dec 2026 05:00:37 +0000
Received: from mail-pg1-x563.google.com ([2607:f8b0:4864:20::563])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSH-0000000AELM-1UZQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:00:35 +0000
Received: by mail-pg1-x563.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so5426955a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187632; x=1796792432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=;
        b=N6z3fV3zWwWRntnVFUQTbHDOXt4Jzl9EROzuJwzxWuPjm5+RuZj50B8w+wglPigT/x
         PCDv7j0vNWfKtb8lBgcOui3ePFFXFiN/45GFD7iOsFb54/sD9//lqWiWw2nCyLUcCuGT
         cveVE0J847kkhv1BtkcohMdqp8+/X6rjSVm44Kn8+JkGekJlyy1K1/2t3GTBGcc+XRHp
         JgQlhmPvuU9ULALGm3wx7/IhINl/FgPfe4TK7THxDEF3+JdXnGVfnfashQCMcl2eZUvd
         MQjtl/hyEJOrgOHMQzZggtXscpYpiozcuCYD0N4xuDdaY2MvWGolgqv/MIdJnX507ZhX
         Rziw==
X-Forwarded-Encrypted: i=1; AL+hErGJfIin1izTTcMLpb1XuiLZNiytjsJ0ZKyDbNH4QaMJAHJvLsQx6+7J2PitskDNOFYsdcFVYFbUvkCh7hGIf5fm@lists.infradead.org
X-Gm-Message-State: APuU4Z9Cjj2bSeilDwFb7bh/nMNTRJsDYs0CoSKD78W0OIyp5gQcps9o
	e2FK2+nykbnsEX3bdZJ3NYcoU/HaowjzSec+zyzbh3gZXqpveNumXRUTpDfQyUsivD8mho1Tx+d
	C2YpvrQkUTYuplD746inVFlkoHAfL3woVl7pwuIsYp9V2AwQhzv9tCTuSBelugm+0NVOjN7aJZn
	y2JMF4mMzwiW8OavXeLN+kc22YLbhHMkitb875UOy/zI6GwCyQdO/6dlfVYeA8vGIQw2wyGxZOz
	T+2vvrGIaORqwc7SEEmQJIy1Z3+cXPt1SM=
X-Gm-Gg: AZFdTZeqIoLH+Zaqr6c0KYvvEtzzK1zB+tkPNfH5Gge/i4GCgZFkj6yCNF++T85FvYR
	LD2GnGFG6MiVJ30PfQ72PM0G48kqohfCayWO1POuBxfHevv+sayNffU7MiITDa1N5uBGzClEg0l
	J8lCPrEp7ifyFYrK/TWuLW8uFUz8tuitMMoyYVPsp6sk5mr1qCVdDjyc7CQfhS94Pvlbzoc3wsC
	upiSK307XSM3dIEG+sbZy+5RSFbo9mCsH6uofkUw3C1Pxu0wD0nP4AZleUC+BjnysrebNpK13om
	W0Vm3Ij0Fxtl4xYr6b5eZtREyHoHgxzOKjQgV7+R96pPSqjU9eVRHKpjaWTBfBizGkZRrrJQm8m
	4CVlbMENRZf70w+UY+BX4fAvigf+w2PvpZ1ScbEri1rlXf+3WCGlrlJdUNf1bHMcjn9qqzjuULf
	I8x08wM38o34Z/qSXuaBATlHjtzKeKk6ig1VpqUiaPXPE=
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id 98e67ed59e1d1-3b532db0513mr18551367a91.19.1796187631991;
        Tue, 01 Dec 2026 21:00:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ac84fd5sm25959024a91.2.2026.12.01.21.00.31
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ad74fdeso203116286d6.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187631; x=1796792431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBFXF8AOykdGTUwvXYWRzoBp6/C0IXFtUbZeR8Z+SUY=;
        b=XIjWXd6UMcaNVAmM8x88YYSpFFM/ztyHqFPb7I5++QwbYpOXwAtdLQ8Ri8nSj93/7q
         6743f0JoFTqGWFQyCwCQBzLvEJlx4yUpx3K1tkjtX17NJZtHV1d0QbV8MX575GDyWh0C
         1c79qNyBWFfg+X2NyOq3HhSPBRlHh0DkDT53Y=
X-Forwarded-Encrypted: i=1; AL+hErHhsq9hwe7Q3zUKJ1IBvwfCKEscb+wpHNqqIH4Onnutr3thd8LvR4VUJoGQj5Brf+JB2qI2QjQ8PIRiN95TPkzd@lists.infradead.org
X-Received: by 2002:a05:620a:1a0e:b0:93e:618e:a2d0 with SMTP id af79cd13be357-949ba9fdf21mr6975597485a.60.1796187630859;
        Tue, 01 Dec 2026 21:00:30 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:93e:618e:a2d0 with SMTP id af79cd13be357-949ba9fdf21mr6975592285a.60.1796187630380;
        Tue, 01 Dec 2026 21:00:30 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2992431285a.19.2026.12.01.21.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:00:29 -0800 (PST)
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
Subject: Re: [PATCH v3 03/22] ARM: dts: BCM5301X: N18U: specify switch
Date: Tue,  1 Dec 2026 21:00:27 -0800
Message-ID: <20261202050027.4062568-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-4-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-4-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210033_502671_EBD54769 
X-CRM114-Status: GOOD (  10.88  )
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

On Fri, 20 Nov 2026 16:25:43 -0800, Rosen Penev <rosenp@gmail.com> wrote:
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

