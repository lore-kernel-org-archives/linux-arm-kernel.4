Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2442606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Kz28HYi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOwTIWZh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=; b=0Kz28HYidYuzj9
	Xl6fpcHNAt47Bsh5l8miYbkxitU60P2N+ALiqXk9/yuI58vP/NDTkI3sP+vV2hzbDVIv5SeBmSWg+
	ObEtCSTFBKeXqRfsi0zbM5GswRUEbABuVhJRd8SAoWJ+Izc4/DcEnjtlVPSmZ7FbMHuCI0L5bcYrs
	k12g6Z+SHtH5yAFCyeG7Bm9m4zaPLq5iFn37y742mt0MoBJRKrCIYcZmRXl/V5LnFb2fsTVIxaQI0
	zHMJD/T5k8W7jiVJTmkrQ5NxA/q0DI4lpTHqdc7hKJ6m0SuilCcjj7giU4nSDUtXJO78UUJuq8wQe
	TE8iVoOrx90KCQaURZLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQXl-00000003Ssi-1W6l;
	Tue, 29 Dec 2026 06:18:45 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQXi-00000003Ss2-20sq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:18:43 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11218033eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525121; x=1799129921; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=XOwTIWZhuR3ic53vFBVrx2N9rMXUKAAJho4jTzefjvyLi8BBV/emyGyh9CAtt3TpYu
         yynp52DGw6qZvU77jIZM97k3HdbNUIEH5QlMnnoafTxb1GQx9XjuohZrJpoHBrzRa7nv
         e8yWyIjtdUNL3GMuwUw7+p0gYyYaihZt9MDXd2zlG1HLWyPWES/xyCF2DJKUa08UUG6S
         1AnJFuvRoMz53x0nxYjURdrflw/dQIm/xVI5BH2QYPdsucvdwq64MoRebWL9iaF8Ij07
         TDjbWeqzW32J8tF0zDR8JCf9q6WB2VestNQ3DVE2QziZJjmbKjk9yVWglOj3JdtucQF9
         mErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525121; x=1799129921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFfEi5MvGcUu5wWysafjM7zPZxUxHUbcsXOIjwaj4C4=;
        b=1Rwb7UwAOZimlZ686c2bQf4ff8PgknAoA/z9O2Xp3icf/EBbwpkdZwAUbFUzjfo6bi
         6nrOB4WsPcTbT1nUz13EZr3pYdi+tpj8fzTZUkWYQWrdjjpALdSILxoMen3USFXUSIdn
         oxdBlBL1X7HUCHyF45kynELLBo9e3ie2jAp6yIirHyZAYBXYsUS2Pzb3Em9l7Q3BPfIg
         yCBVvNBRh1HZrKlqoRrdnlrlyJHRj37Vx8queShbvEQODTIBD0xrUnBF7bwanGN/+gSb
         cFsmqeMsJnpQLfp1/holsuq4RfXlGKTATOIIJu2dd+a6IS7l9HJnLellDCGLDZaqkxz/
         msDQ==
X-Forwarded-Encrypted: i=1; AL+hErFplwyJSEAG0qG1crvPwLreoroB09sR2tCSlRMNR17MyFs39u7IdnjmOnjUDaAvyQUD/UPQ9FXH3NIMFCZhYMNo@lists.infradead.org
X-Gm-Message-State: AB4q+uFR9ypVwBEVXg3/9fCYzo3YYBT+VMm7I2TYo8rtRq7zZ9jDhA2H
	zteIPLqCgDH9GvGiaBtqMobd9Ysxam9dZv4A3a5cXHNjFth4/8dNM8zP
X-Gm-Gg: AZFdTZdIt/eDH08kAcS+NALW1XHbCtu8f6dt0NYEtAvAFNmaDKLD/HsQMHqn22KBN69
	fa+n6Z1Z18LXybVLOO1GEYX+P0YfM1EZwB9CbbKXcV5ZBAJkaWC4FScFHBRben+kU+STGq6j7/C
	1WeOIoWqFs3sJRBT8j7WD92vJzf9y22NtE9SyowzA5wjgR89JQc9iIs6YaNmLy2YEKF4C0IikYV
	5Uf0LHQr02FFb09i2oesz5jdUF7w3GrfjvUDg5WySvdl6S7xl4+KWk2NFnBT+/TNnHkgAA217VU
	0goG/Mm9YL6J6CyedIy5mcwVj7c3Llwy6fedWfRX0vgzd7SOhWI6yIj317omjYgCU6Q7FVKc1UX
	i9IQaqohspTZJCtuwPJ5Q/AOCwBCwq/FowiEjrm3qQgRM8oYfrmr/f9uhNXffHGl/dEykWHdzvT
	38T8wLqyRmFsEfK/hCk6FrD/mciTQVE1KqOagcz/TcOvqY8uLo9lRpf+I+F3u6f5uX9+DBMj5+N
	+sTC4+S7AbuXORvWaneaSaIeG4qmU2+4yPchzOBbMijUpFhbvH3B48u8w4LU15icDXMOleM9k3a
	NJmWRprJTDP7QkqsA7WszzCrEkSP8mEDg9QXVs+zcSQm3kDd+GBSzm7FwGRuOFSiFAw=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr23062696eec.23.1798525121017;
        Mon, 28 Dec 2026 22:18:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm59535806eec.12.2026.12.28.22.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:18:40 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kever Yang <kever.yang@rock-chips.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: fix vdd_cpu_b suspend voltage selector on rk3399-firefly
Date: Tue, 29 Dec 2026 14:18:25 +0800
Message-ID: <20261229061827.354-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
References: <20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_221842_521347_60AD9537 
X-CRM114-Status: GOOD (  13.06  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kevin,

Could you clarify how you checked GPIO1_C2 and whether it was already
low before Linux probed regulator@40?

I ask because Heiko dropped the same selector change in 2018 after a
KernelCI Firefly stopped booting [1]. He later reported a pull-up
on CPU_B_SLEEP_H and proposed explicitly selecting the pull-down [2].

I checked the live DT on my working Firefly with Armbian 6.18.45.
The SYR827 at 0x40 has selector 1, and its default pinctrl state
selects GPIO1_C2 as GPIO with bias-pull-down. The fan53555 driver is
bound. With your patch applied to ec4bfec84a86, the compiled DTB has
selector 1 but no pinctrl-0 on that regulator. The vsel1_pin group is
defined but unused there. The U-Boot v2026.10 DTB I built with
firefly-rk3399_defconfig has no pinctrl-0 on it either.

I haven't measured the pin or booted the selector-only change on my
board. Could the fix depend on the state left by earlier firmware?
Heiko mentioned SPL and rkloader as a possible difference [3]. It
would be useful to know if the board revision or first-stage loader
matters before this goes to stable.

[1] https://lore.kernel.org/all/10782218.jfpm9omiT7@phil/
[2] https://lore.kernel.org/all/20181204124653.3872-1-heiko@sntech.de/
[3] https://lore.kernel.org/all/5740207.Zs2D9gmsc0@phil/

OpenAI Codex assisted with the archive search, DT checks and drafting.

Thanks,
Yaozhong

