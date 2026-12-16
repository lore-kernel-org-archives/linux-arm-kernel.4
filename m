Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A09606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Td+cb7XK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiUCpafE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=; b=Td+cb7XKWawWKx
	+RPIH3CmkzLHE9YWphZgH5IngbmHXdzi6TEQS1mfnnIWabEJjVeQJLa/SZLntiXRAVib4QPYVmlOh
	YwYPMKrpeJxNP9zSTXxN4PFuYTGeKd3w9PnUJ5N/wUdGSqcx8kYwFVBTBmHQVE/MnO2d6jawRdc0s
	6e/0YUfdgSSQDTEDhcPnHsp8MxbGrZsFoWjElRpGe2kguAT6FvzX/LC/sPmPTggYDQtg3tMssPhDl
	Q7PQPOZkV1eNgt5nQuvpLrmctDib6QIuvvS0xK1q63Rnq7niwXdMKyYgRIViXQRztGQprpA2FZ+dq
	6qQgNpXI/Rwc+lF8gajw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnuW-0000000DgZ2-1cgz;
	Wed, 16 Dec 2026 12:15:08 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnuU-0000000DgYh-2Cce
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:15:07 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so980116a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 04:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423305; x=1798028105; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=uiUCpafEzRaz7yO4vEjB8ilSz/VJw5Ou/Ra/hZmZSSTtLOeRGcac0b4EvhAcR4g4T1
         fWHGbfY5LQ/34J7nlq4FTzCWsyG6YsP7N8cbHV92Ks+QAUN0D6y/HwQN9EcqNV8WjUbz
         GPGZvXj+P1/LX84ee4eo5R9pEF609DRqmDo64dPxdx2f2njGRKtEn5gVwvz+R5qDti1r
         mNmV5UP1eps5LeKg/gLN1GD4iic5a3BLGkBQ0vUXdJYm/mo379Vaipr5KZaQAHt86OsX
         qW4obMNUE9pYOUPy+uHsMQlYUq+DV7s73XWcWbcWGjUGGaf8FnvU7bbIKfx42lF3eiBq
         xL0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423305; x=1798028105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=J4Czl4BjFc2fU0fPtrw9yreoDeXVaHoQOWkWGJs8OOE2y4//eA7lBgL8uu6w9vKuir
         XdVCuKu1TON5ntYiuifhjybVSwpd4MPNKXHzfwFoTJS3W6w+j/Oh0Muc+54bb2Q8w7mp
         0dEjAqeOBJGsIocnKIWWqnAvh+Ifs+pz0gi15dddOhjh4L+5wPrghoHGelAtknR9u+m+
         oQCjRKHjsO/ZuKPlxBPPEiQtb9ypEPu2zQucN9bdNdu0Gm2f2hVqoK/lO72cSLpfqGn4
         Rbnc1lX5XMDqv3hKcuNTHxipR5SoEPmGAQbe5hBfgOBG6EFK6iwRtmKtHPFQ78So7OJl
         rOgw==
X-Forwarded-Encrypted: i=1; AL+hErFk5epznAvEdshRnjOtiOZqfKiFJ7ykyuDgtQUyhrn5/OGlz6Et5KB/cRcVfXoybvkFeMlGbtHVY36cnPaXGGG8@lists.infradead.org
X-Gm-Message-State: AB4q+uFQnZ2ThidXcC7GFz8644aJlmPv+UeJkwTiShRaG7hh+4lJNAJT
	7ZCiAZOzSRnLGMyXFDRHIryO5EOV0hjyOiKIgZmnVvYuctiFwHUOdM23
X-Gm-Gg: AZFdTZcUHyyJInh2UIPbb1hPhEXNezzTkA78xDPi5Sz17mqrG/Wj2PUuIqLzOnhalJM
	hVhNOqMmpoE8ItYD5tfXnPOZyp4cwA+4WmcB262fVQ3uLSDO82NoBiaZ87UZ6wKyTd8iHe2UFld
	29ul3rUw5uLmhxQzrVAG3KM4lRULQJ4TSZH6WniGylRF9kOvBZygNLFkKeKQNTCtyg+63MUnq/b
	ihvm4c604efCtVW1wfU4nDXh1QRqzylh8rLx7Z9T/NzzYngNSJ4CVyAV7rOr04Vz8763nNmM7aC
	62+ZiDMDkrVUEaD25WQdPEq673TZkW6/+wtSBoYreNiYpwTXAE6zAk9qyupIlDvpsFe264j+TAp
	4LYMaJbIDKPSyrx5jFLXJnjGGcHbCell9R6ZlxkHakSSofYi2dA5vi0mofzzsvDQNxl9i+WU6Qz
	KJjJ3A7z7YuhYjE0V4iNMzvt6e5I1c1LpWVrCfQ0I6dXUiGPyhk5N0av3kcYxpUsMMlJ9c0Og1o
	gmVt8PRTThm/6aOVfhbje6htO4GuQ3f1PYa3G2es6LossfoRoPduve5uzzN2E2PnQ5VQhZZ1qcn
	pXgcJFhJ5QbhEAJ+fifIfoWe7hgy5ILWzNbC8hI44kEyLSWc42dCq/Xc1b6jfmLMGraUdCvGwh0
	6
X-Received: by 2002:a05:6a21:8a89:b0:424:4bd2:e1bc with SMTP id adf61e73a8af0-4282da30523mr2393709637.4.1797423305069;
        Wed, 16 Dec 2026 04:15:05 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm2560285a12.3.2026.12.16.04.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:15:04 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Yin Li <yin.li@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on DT platforms
Date: Wed, 16 Dec 2026 20:14:54 +0800
Message-Id: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com> <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com> <9edcc425-0884-49bf-8402-0f435af052d0@arm.com> <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com> <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com> <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_041506_592246_253E5540 
X-CRM114-Status: GOOD (  16.04  )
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

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben,

On 16/12/2026 11:26, Ben Horgan wrote:
> It would be good if there is one. I expect it's still at the
> experimenting on fpgas stage though. I am not going to impose any
> extra prerequisites for new DT bindings over what is imposed by the
> DT maintainers but I was under the impression that fpga wouldn't
> count as a real user. Please let me know if I've interpreted the
> situation correctly or not.

On the board DTS: providing the complete DTS file and merging it into
the community may be a bit difficult - it needs internal discussion
and will take some time. That is why I initially shared only the key
part of the DDR MSC node, which can be made public directly.

Yes, we are currently at the FPGA stage. We plan to base our
subsequent production kernel on the 2026 LTS kernel, which is also why
I am pushing some of the MPAM features our platform needs towards
master. If some patches are still under discussion when the chip comes
back, for example the device tree series support, we would have to
cherry-pick them from the community first for feature completeness.
But patches that have not entered master cannot have their quality
fully guaranteed, and that is not what we would like to see.

Actually, I initially assumed the DDR MSC would be a very common case:
after all, MPAM was introduced in Armv8.4 (as an optional feature),
and it is drawn in the MPAM specification's diagrams.

Thanks,
Ping

