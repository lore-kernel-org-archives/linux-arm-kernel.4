Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40694606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4dZtIps;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Eyx8rjmK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=; b=w4dZtIps1aRETKNRuV7MD3LBOo
	Cw5MH/mhHPZsP23TP+//tEz9sGwzVx3B1mLmTzYSCSXEYe+XBNIIRdQ1e7pCpQnr12CU8phWHMIrf
	Z6d+MhB4Q//kcyO36QnOXNXQJBqrNuf5Nba4kyHsu9aU8zjJMQqY3TTFvJhkjuN1YNJOdFxWJ2hlp
	o9wcf6e0A/8J66Pgeosnh13G/c7kZx0u5wgpYq0HP8hZZIRYz6UfvgIhOlrVccpZcba0CKJceRz6A
	jLigsC9tGfai0HJMDj/jNRMZz6Tu0STzR4SdyxzS7mWkrqrrdKw9hh0dP1VI2AXcMzOxG8M6VO0gP
	9mmCVjJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwmc-00000003lW8-2Zbt;
	Mon, 30 Nov 2026 08:30:46 +0000
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwmE-00000003lRb-3dSN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:30:26 +0000
Received: by mail-lf1-x12a.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso55805e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027421; cv=none;
        d=google.com; s=arc-20260327;
        b=VLqYzgzf3D6qwm6X8HNGq+pXwAVmrAJq1CC+vWbqSZeSBc6YcCrMZzf8eeIq0GvstA
         rq/g3o/hspwhOMV1c071HHS/5gM8QnjkS8Jak3o6JUAkv96IQymc9/H9iwo1v4vHsUCv
         yrv4JH6fSzN8KFrTnoZjCKH8/1//XG7QJ/iQgqDlzqBGmH7T8T7Yd7ctRTVEl16GToXp
         qoMBlxBD3CKjvVcErIGFlaNC0CWiLghbJ4a+rt9e/Ui9gKn7Fn+he+IaplQwkZ9vl6dQ
         A44AVByLhzDTe7QxXw+SoPRpWg8vYpvJB9fsyt0CIDoMUC5/9TmCZDEBaU/lz0cciJt5
         Z8mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        fh=8IDkcM4ZnyyxWamw/UZiMjLOA2bk2z61V7mJghLZI+E=;
        b=RwiZNnuXlcNfdQuUxtpKZukDrML8p/v2dLcjWY09XpBv7rcgSKwVHZ/2/3/FqpJTWp
         zhVIBuqg02zn1icOYynncva3AQasievTaoB5n/wusTO2iKy9mL8W9zvi2l7gODrLAAQN
         2RhSJ0u1Kj2ivKB6LHg2JB2eHWLmSfs8NfyArnzg8gCi80kmEHyM4J+FnJd38kDSq7xD
         0rCl+8mbECppOehpildgW66PhuwoBqqZ6fNzw3FQzaWRbinAfbtLoig8trtl2RzjL73p
         vh+6tO27vks96W8Q8sJz0B9Ta4HcS685/EeoLOCqCjVNo9+mJH7b89o4LRC7QfbMfdtM
         dV/g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796027421; x=1796632221; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=Eyx8rjmKcbbj0XiAjRcKpq7C3pyD9GNoD2rzLM4Hgbb08GmUddl7eAeWXFodEmZcKY
         eOo0y7Q4UMbNFUCFWxiy53czIz+UH13v/v0KV1NrrmuX9ynRA+WKZdeoirDaqhpoR4/Z
         m/CiYsItt9nhd31wah+hxBvutqku6qC118vGH+Cj6lLv/oVshy/7+i+oEDsAhrz3Sqs0
         oYcC4BEnMAEPx8H4rsPwpdOck3G37Shy6vm1NdOoWnoNb+VXPWYG/BhJkHN2i07pMeBN
         FAaicDfotLRyp3Y35HIaNZyIgU41g24sQYyhS6u37L1NQFIirKgEUU39tzWDkYxRXhPf
         YnQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027421; x=1796632221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=TKrGz3a9a1jRxR9t0+mB9tfCOJ2Ht0bDq+QW61rFQhNTneoZQ7gHiK1PGQ8ZUQXep6
         uPxKle5oud+L2CEu7lDYuff8Dl/3ZWyWeiCssA67bl4wDrhYtnPKdEalSzx3kVT3rWDa
         JE2Lw/Ob3aacQng3uQgwVpmNJt7KbC2AVXQD7yNzEYS3m/CZ+1xX1BAighNhEl3F7nwy
         5SkSX0WBi+xCGLFzgvwupojK8yuDkXw3uSxveG2C1uB911iCcGaeKsGhZEFle9oBG5FU
         imtGiGtkCDawObcXedUo5K1uUTnQ4VUYSupGcRNw/+VHVa6KGJGuJO1LQtBp1iKVb+DF
         itcQ==
X-Forwarded-Encrypted: i=1; AL+hErHTNGCvBST9snBdQ/+JlMsDegTqFO67ge6Z52B0pBBYlakJ7eW11t/+MxLJGXjtgiP29mL3NkYIjGbISExybyMO@lists.infradead.org
X-Gm-Message-State: APuU4Z+n9gAsqdFfJorLiH3MTY3qwMDKcHUPT7yXlWmAQt8lOn+PpTJF
	OjCuDOtu5mUOudSXT8vBgVbbJkWrfAbqSRCx7rfZAhaNtP+INkX/o8jTJRluT1ZWqLWRlu+z7zG
	lsLbIxLaY9SDHRTUsAho5oeVLsdNm8SK2yrd2IUTc
X-Gm-Gg: AZFdTZf96HoAkjUahecqUFWHMyohbShimguUr6L5Ydnz8kfWXMLazs8jaZzPIA2RjO+
	di4gk1pgCB2i4jv4NFjSFhHl3ELS3/iNDX6Y/HznqcbM8hZG+/pTnBb07d9xbhbsqNGLtsNRLGa
	l9cEg4UEmkhuRj/FroCSNMnRQpMofE7YThVzCWE8kssUMNYfHcN8bXxrZpPGAJdUBfPxSzY2rII
	DsS5K03U474mVyIV3V5lAHddpe8X+qB+lMdSKTHQHlrOEZ9zk8F5K//e6uMvDz8XZYkH5gMNq0r
	L655SbbXw25ccnZdn71+BCZHwHd0TKAEp1y2mvlPoP5+XnfCCidJJZCUgFuCA6sdFSr2SqGGxGL
	ljmiI0qAXaGRoKYjxMrmX1mQam3wh0sVpPp18XzZdyEZYRS6HgVcwoU62U/i1PZjuO8XyEnPGgs
	TlYr7D5vvr2eQJAYqFXbfjAdr7Tg==
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1039039e87.5.1796027420241; Mon, 30 Nov 2026
 00:30:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-5-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-5-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:30:00 +0000
X-Gm-Features: Aa3M54qgi2JEjUd2nc1TLASUUWrcoAoW35U7grNbPn_a1ZlMi5eEGPGFwwZACFk
Message-ID: <CA+EHjTzuPrBL496buei0gNaKgX7AYsLpbQnxGUwR+c_08U8uBw@mail.gmail.com>
Subject: Re: [PATCH v4 04/11] KVM: arm64: Dispatch stage-2 destruction by VM flavor
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_003022_925184_03392864 
X-CRM114-Status: UNSURE (   8.90  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Steven,

On Mon, 23 Nov 2026 10:42:24 +0000, Steven Price <steven.price@arm.com> wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
>
> The Realm callback will only free the root RTT pages, because RMI
> teardown destroys the non-root RTTs separately.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

