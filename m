Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19140606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y+5xV9dU;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J3ZGPZBr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NgDfNJhvUkVZ6GjWB5uUzCgUU17bUey0yAKXrRXFSk8=; b=Y+5xV9dUpr5hzh
	qOKoy/3CTj5nv3NeX28xvnrWPE50psf8kclecOAbXmWo5Tm5aNxWur7+Q/4Ov9L9JibvTxvqAsWqi
	YYoLkpuALxQ2Kgz1wBqM1d+0r14J4jZmVgOIYbtyKDolnirHvPt8ibEEMkXpLWb8zb9hagFG1O4ay
	YDsq561OzcnFuvIZKh/i/pHOwt2EKmYfiRl0E0TELkqyTWySwMUwPukptJBIO0UMjKRFGuJPdndp0
	87dqMIz6jqDSTlx7GMODQxWp+Ip8VzVLk2UR6OLVG8iNM+8pNRuS10533mT94V4ImoXoDK+oC2JCZ
	M1pcvRQe1dC/1MNNVw6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacQa-00000006fUw-22nA;
	Mon, 07 Dec 2026 17:23:04 +0000
Received: from mail-dy1-x1361.google.com ([2607:f8b0:4864:20::1361])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacQX-00000006fUC-1TBG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:02 +0000
Received: by mail-dy1-x1361.google.com with SMTP id 5a478bee46e88-387504e1934so3875809eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664180; x=1797268980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgDfNJhvUkVZ6GjWB5uUzCgUU17bUey0yAKXrRXFSk8=;
        b=Qtml/9s6XGXdhUULOWOEnUukAS9gjULhcnd59T5rGmRPCPAKd3NZ35KeJadsjfjse+
         s4tc1SJcjKoj+dITnOE1KaspM6lkdc0VzUE6r7vOCu+YzvcbXwr2TS8PMZijSf77BuWR
         Do4JpginT3eWO9n+AFbfUXxeG4J2N+i93Y3tdM26uNwIPIJtzo79DH2LuzyUs4AlHp2i
         Eq0Ou69wOeuGqOcYBx819/XsIqJRnWoQtdePyLPhL1bfJpMtMIFORt7N84Ry1vy29UIk
         Dt9ZmzXutRQz2+1Qpw8dEZ/YoVk5DVSJI0gVGyqsYLf8mDA27gsdiiTT2n+KSwaHPCdT
         4oVg==
X-Forwarded-Encrypted: i=1; AL+hErEc/AvCG/g0se4HZtkm31UbWCmPvv4pOhBG2wsWrUJrtP6nEhVKT2nRTi1Z1DlkDlQpDjzHZlPI0xHOvIXNw2Q+@lists.infradead.org
X-Gm-Message-State: APuU4Z/nNdAj3W770Ua6SfnUsascn8/GdSOhHKSjs5XhT1DYgvcsbR0v
	PlYYkkaNOJoOKcT5ZXhRe/AtDAo9H+ULi/0EHhBiktXCwCPqgJ5Ey/yhlW5ae+rAi/Yh1uLxqOZ
	bUH8W/raP4vn6PW51n7jlwUO4SFHOXCPTB79aRUOUvF4qnUnX029Ewb5OBjDrmPMbCxOhXF0Jyw
	uQvM9ohglmvEiQmLa8NjPz+BlQa1daZ6HP+XKyIVc0AlrkNh12mSMiDzBJj+XrvAbbLItBaSkC0
	U5ynvMya2KBgRCZS9TXRNdEe0XbKQ1mQ3E=
X-Gm-Gg: AZFdTZfqR3ozI1doInnm9penv/dEHFKMrpjbkTXCTfysyc7pMfF1Pn2THyofdTkpfea
	zAhmryKBHeMrXrDgsCeYRlM85ugOkuvLoGvr/ZqgVxCRA59N8m0JmgvvXIgOIUOLKoxLLcW7bak
	/cKgjEWg/AqdKYnhTH7orIqDk7ZsG9joRAyiKNWwkI4vK28otkAa5EUC5hS+KhSmtZ9jbFpJYRx
	tbezePjsO0G0NBBMlHLbd9IkRWv4tLNgfeU+jpfEmsRMXTr4i3kyIB79sEgSDUSIqpL2NEzhq/S
	T3P5mcKTNaiYFcwtj7YFlEBQQy7dZ6XLNPxxXUOAY4YMFU4bUQUd2m3Ap+tZ5MYtyVlQvX6Fbni
	EgHUHJXBp2NRNCi4mds/F79kM9JflwDy7ggXq9UJQoNT/U3WHcLUDpnQrJEf5SZcnoFeudAm/x+
	E+KeJd/UcGWob5S7aps8ogWWn/sxlUdjq/D2de6ZDFtxQ=
X-Received: by 2002:a05:7301:4307:b0:378:1191:43ca with SMTP id 5a478bee46e88-387521575a0mr11176309eec.18.1796664180054;
        Mon, 07 Dec 2026 09:23:00 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521738b4sm1826380eec.5.2026.12.07.09.22.59
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:23:00 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce13c91257dso934472a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796664178; x=1797268978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NgDfNJhvUkVZ6GjWB5uUzCgUU17bUey0yAKXrRXFSk8=;
        b=J3ZGPZBrgmmwVYP22WZmTt8d52/OevNo8ljNEu9wHtYGpKDnCRzR3lO7KUkc4EzZvq
         EY3UrX01QqTfDBKsUyXwEOWc3vxDexQKMKsKRjEru/zbyZDAn68jewLyxla/7LjyZ0Dq
         GrCr04+/GOnWEcJMW0QKukg8slYbBvt7ltbWY=
X-Forwarded-Encrypted: i=1; AL+hErGpaITu4jtk0Mn+2Sndu5YNYQt2dO3gbaT3U9+mtojVWY+y34zuLSOw8tP5CG+KinKUeckszGAi9hbsfvpX76rr@lists.infradead.org
X-Received: by 2002:a17:902:d986:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f1ba1d0f4cmr103005835ad.51.1796664177992;
        Mon, 07 Dec 2026 09:22:57 -0800 (PST)
X-Received: by 2002:a17:902:d986:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f1ba1d0f4cmr103005655ad.51.1796664177558;
        Mon, 07 Dec 2026 09:22:57 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941c5dsm53356655ad.54.2026.12.07.09.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:22:56 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Linus Walleij <linusw@kernel.org>,
	Ho Jie Feng <hjf3108@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] ARM: bcm: Send the BCMBCA CFE wakeup SGI directly
Date: Mon,  7 Dec 2026 09:22:55 -0800
Message-ID: <20261207172255.759043-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
References: <20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092301_395370_D05FC88C 
X-CRM114-Status: GOOD (  13.69  )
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

On Wed, 02 Dec 2026 22:23:28 +0100, Linus Walleij <linusw@kernel.org> wrote:
> The GICv2 driver learns a CPU's target bit when that CPU starts.
> Before then, its provisional target mask can address multiple CPU
> interfaces. CFE wakes the secondary when an interrupt arrives, so
> use an explicit target for this first SGI.
> 
> Map the Cortex-A7 GIC distributor using the CPU node's interrupt
> parent in DeviceTree. Use the core ID from MPIDR affinity level 0 as
> the target bit in the integrated Cortex-A7 GIC. Keep the barrier that
> completes the CFE mailbox write before sending SGI 0 to that target.
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Link: https://lore.kernel.org/linux-arm-kernel/20261123142203.3860616-3-hjf3108@gmail.com/
> Fixes: db4d1458f203 ("ARM: bcm: Add CFE SMP support for BCMBCA")
> Tested-by: Ho Jie Feng <hjf3108@gmail.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/soc/next, thanks!
--
Florian

