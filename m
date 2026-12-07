Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDAD606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 15:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=chxHQmae;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvagyJqV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=; b=chxHQmaehYDU1ycjKPpLSkKMom
	FuA522uEKxgacB/AwKOXLt8yghX++d9ZafsTbdemrtNpvjhOtF2RHmd9iocGveN/50/vJDXW0TfJF
	eDoh5NyWb1GOBxRt9HlIxStmX+ZIc12Zg2onIZgcYZkIv2qGyvT3pe5d3wb3JhFW4VbHERDCOVfK5
	oNG2pHtABmJCWoIT9qdLFmt8Bi/XKslww9q6nlbZ0aPAK518vRTeqiYr8G/RySEG22OAYPSOUwmxS
	8Wbm3X1lZaWEB7std8I/DUm54udgsK3aRlYyaooqfzd1yCF6gNRxLzWOLQ42YTcmR0GRKJ/KKTS8h
	poKvR6cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaj7-00000006DpP-2AxJ;
	Mon, 07 Dec 2026 15:34:05 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaj4-00000006Dny-3rOz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 15:34:04 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1129318b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 07:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657642; x=1797262442; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=vvagyJqV5F3SC3VhP226+xemSk0ufhlxW5t55EYEVHa91o2bDn5b9PjDHPAA9PvB4l
         7Zrimq9RzDvefgZok8odFg0CK5f4PDQl7lUkUNycqiTOqKO5pHlQ/Fls2euahXdsWodq
         hhZntDBXM1+GktvsiFnxMatlMoXOCyPdeX79izeCWfPFGMBTW/FipNIG0XiNyQlePYjl
         pcpli4fw4J5o9FZVkTYORLBXpv3W1IxcO2bV6kvraWn1CDbOwoZQ4GIwHzREVhbSWM83
         4iXDDWovSwAqcVuRSMQCij0KBe1WcZSRNcdhAOtS12OY/glV9GfYd04A+d6b5tk7xzLm
         hXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657642; x=1797262442;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSyeJTdaVBM/Up0plg8IXvIkv1Qyf51EP+4fH1tzf5I=;
        b=fKve/TnCQdIFZeDjseKCxRqCnppYG1vsoM57EOtSGmg/QhBkuEw/JNM2qZMuvwcgVS
         VgFuV+uawda1zkyCTtcBnbl1hV3v40GAoC8uo7CXvo1frAFYB7XLzV7PzjTON8hdEIrv
         gy4KCBlnt4wAf0P8FZlNB0t4zPpl9Sduhhc2l7gB2VoBf9Kb3BHT1HgABkqajMtpDl/q
         8JPdOY3GzlPGE/6X2pRie4ceoLKg0seX67NMthVQJI7Mf3klaY4b2Hn1EXYsbyZX8NNj
         Gk6yj3cJFbWDJM7Nop8zFwFvrqBPq1dS3f+gGe6VvbGi9XBNUinLS0k7JuK4aeHDIWkN
         xdbw==
X-Forwarded-Encrypted: i=1; AL+hErHVpRaeNQ2oY/faM6xfiqIm24AzVTEqOcil+At5krmor4wKI4/z2uO88d9pdDGsyWFXH3qsH6DQx1+PTXaCN6zV@lists.infradead.org
X-Gm-Message-State: APuU4Z/qBhY8gRoW9BpeXAx6LpPvWX5em9/Iu5krPGv6ymq6fjcdd2jr
	UMxsL5vCedje/uTlBqfLhF97tFKpcLDXmf4QeNTSPUH/7lnvQDd3+bTB
X-Gm-Gg: AZFdTZfV9QxOC3vlQEB09pBOotN4JTHB1vAhT4CSAGZ6Tr9qjTHdHmhWOnYq5YzKmOz
	mkjcmz41OPLZwsb8qKbf9VJoD2BHKFqmript+6TzK0+q8fpsFN9s1Rc0S6MfECr/AMx+/BVrfgY
	pHj+1D7+IARHbIn4gTxWQr+4UXaQoKljWTP1xUswwfJNEYobu44BTiEN67B6gD6QNkDka31E9nB
	MIW9I+nX1RmMHCkU4lzwVDV1R/H9kwpUmnlTMURadNl7ZU4UeSsSrsTgL9KU4hW8DGjpw12Fhwz
	S/sPtCUCX+FDMZ/u/Fdm51FUlYFF3RcuAXKZgm+3frJsn5MqOh8J77Qdo9W2CvYGhV3WfDMLAAy
	hUZmHChxyF1khlPrWHhlfhMOLh4cl0FC6qEg53JxgQheWDgAk11HBzstOq90zHEkFgVw58tZq3p
	7lURQKc7zhjQBwjH78oShtA19UwdDBo7Tf5Y5CbSw/4Go0Pxa+43GYG4kCsKaTI2dflv3W6kAjU
	NSo/uqJPcubk3JlhA1TPeap6i+9gR6E/hGlYQ4iyJs1t8nYlmM1dUUVPpoZd4IxpxnDhS41Shtg
	1mv1beyzkgh1FI/GSOAU6o5TQtrHlBn00PyKF1Ut
X-Received: by 2002:a05:6a00:4fd4:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e21e8e273dmr2723722b3a.6.1796657641710;
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm6209542b3a.22.2026.12.07.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:34:01 -0800 (PST)
Subject: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
From: Alex Guo <alexguo1023@gmail.com>
To: "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Mon, 07 Dec 2026 15:33:55 +0000
Message-ID: <179665763555.1182088.8020433850367911296@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073402_975518_75213C31 
X-CRM114-Status: GOOD (  12.59  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

mt7530_port_fdb_dump() walks the whole ARL table and reports every
entry whose port map contains the port. Since MDB support was added,
mt7530_port_mdb_add() installs multicast groups as static entries in
the same ARL table, so these groups are also reported through the
unicast FDB dump.

This happens whenever a multicast group is offloaded to a port, e.g.
with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
snooping: the group address then shows up in "bridge fdb show" as a
static FDB entry of that port.

Skip multicast addresses in the dump, as done for b53 in commit
d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").

Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Similar fixes:
- d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()"): same
  subsystem, ARL table shared by FDB and MDB, fixed with
  is_multicast_ether_addr() in the dump.
- 02c652f54650 ("net: dsa: sja1105: hide all multicast addresses from
  "bridge fdb show""): same bug and same fix shape (the seed of this report).

Other DSA drivers have the same pattern (qca8k, ocelot/felix, netc, dpaa2
switch are separate reports); this patch only touches mt7530.

 drivers/net/dsa/mt7530.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index d5a199293f78..c89c8e7334ba 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -1776,7 +1776,11 @@ mt7530_port_fdb_dump(struct dsa_switch *ds, int port,
 	do {
 		if (rsp & ATC_SRCH_HIT) {
 			mt7530_fdb_read(priv, &_fdb);
-			if (_fdb.port_mask & BIT(port)) {
+			/* The ARL table is shared by fdb and mdb entries,
+			 * only report unicast addresses here.
+			 */
+			if (_fdb.port_mask & BIT(port) &&
+			    !is_multicast_ether_addr(_fdb.mac)) {
 				ret = cb(_fdb.mac, _fdb.vid, _fdb.noarp,
 					 data);
 				if (ret < 0)
-- 
2.43.0


